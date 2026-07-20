{% macro final() %}
final AS (
    SELECT
        * EXCEPT (ad_id, _sdc_extracted_at, row_num, campaign_name,campaign_id),
        cam.campaign_name AS campaign_name,cam.campaign_id AS campaign_id,
        CASE
            WHEN ARRAY_LENGTH(SPLIT(cam.campaign_name, '_')) > 9
            THEN SPLIT(cam.campaign_name, '_')[OFFSET(1)]
            ELSE 'Other'
        END AS campaign_descr,
        CASE
            WHEN ARRAY_LENGTH(SPLIT(cam.campaign_name, '_')) > 9
            THEN SPLIT(cam.campaign_name, '_')[OFFSET(9)]
            ELSE 'Other'
        END AS audience_name,
        CASE
            WHEN ARRAY_LENGTH(SPLIT(cam.campaign_name, '_')) > 9
            THEN SPLIT(cam.campaign_name, '_')[OFFSET(2)]
            ELSE 'Other'
        END AS ad_format,
        'Other' AS ad_format_detail,
        'Outbrain' AS publisher,
        'Outbrain' AS platform,
        'Other' AS creative_descr,
        'Other' AS media_format,
        ad_name AS creative_name
    FROM deduplicate_data
    LEFT JOIN ad
        ON deduplicate_data.ad_id = ad.ad_id
    LEFT JOIN campaign AS cam
        ON cam.campaign_id = deduplicate_data.campaign_id
)
SELECT * FROM final
{% endmacro %}
