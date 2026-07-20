{% macro ad(source_name, table_name) %}
ad AS (
    SELECT DISTINCT
        JSON_VALUE(data, '$.id') AS ad_id,
        JSON_VALUE(data, '$.text') AS ad_name
    FROM {{ source(source_name, table_name) }}
)
{% endmacro %}
