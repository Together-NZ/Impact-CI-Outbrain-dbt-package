{% macro ad_report(source_name, table_name) %}
ad_data AS (
    SELECT
        JSON_VALUE(data, '$.ad_id') AS ad_id,
        JSON_VALUE(data, '$.campaign_name') AS campaign_name,
        JSON_VALUE(data, '$.campaign_id') AS campaign_id,
        JSON_VALUE(data, '$.metrics.clicks') AS clicks,
        JSON_VALUE(data, '$.metrics.impressions') AS impressions,
        JSON_VALUE(data, '$.metrics.spend') AS media_cost,
        JSON_VALUE(data, '$.date') AS date,
        JSON_VALUE(data, '$.metrics.conversions') AS conversions,
        _sdc_extracted_at,
        ROW_NUMBER() OVER (
            PARTITION BY
                JSON_VALUE(data, '$.ad_id'),
                JSON_VALUE(data, '$.campaign_id'),
                JSON_VALUE(data, '$.date')
            ORDER BY _sdc_extracted_at DESC
        ) AS row_num
    FROM {{ source(source_name, table_name) }}
),
deduplicate_data AS (
    SELECT *
    FROM ad_data
    WHERE row_num = 1
)
{% endmacro %}
