{% macro campaign(source_name, table_name) %}
campaign_raw AS (
    SELECT
        JSON_VALUE(data, '$.id') AS campaign_id,
        JSON_VALUE(data, '$.name') AS campaign_name,
        ROW_NUMBER() OVER (
            PARTITION BY JSON_VALUE(data, '$.id')
            ORDER BY JSON_VALUE(data, '$.last_modified')
        ) AS row_num
    FROM {{ source(source_name, table_name) }}
),
campaign AS (
    SELECT campaign_id, campaign_name
    FROM campaign_raw
    WHERE row_num = 1
)
{% endmacro %}
