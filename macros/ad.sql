{% macro ad(source_name, table_name) %}
ad_raw AS (
    SELECT
        JSON_VALUE(data, '$.id') AS ad_id,
        JSON_VALUE(data, '$.text') AS ad_name,
        ROW_NUMBER() OVER (
            PARTITION BY JSON_VALUE(data, '$.id')
            ORDER BY JSON_VALUE(data, '$.last_modified')
        ) AS row_num
    FROM {{ source(source_name, table_name) }}
),
ad AS (
    SELECT ad_id, ad_name
    FROM ad_raw
    WHERE row_num = 1
)
{% endmacro %}
