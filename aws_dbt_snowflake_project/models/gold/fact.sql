{{ config(materialized='table') }}

{% set configs = [
    {
        "table": ref('obt'),
        "columns": [
            "GOLD_obt.BOOKING_ID",
            "GOLD_obt.LISTING_ID",
            "GOLD_obt.HOST_ID",
            "GOLD_obt.TOTAL_AMOUNT",
            "GOLD_obt.SERVICE_FEE",
            "GOLD_obt.CLEANING_FEE",
            "GOLD_obt.ACCOMMODATES",
            "GOLD_obt.BEDROOMS",
            "GOLD_obt.BATHROOMS",
            "GOLD_obt.PRICE_PER_NIGHT",
            "GOLD_obt.RESPONSE_RATE"
        ],
        "alias": "GOLD_obt"
    },
    {
        "table": ref('obt'),
        "columns": [],
        "alias": "DIM_listings",
        "join_condition": "GOLD_obt.listing_id = DIM_listings.listing_id"
    },
    {
        "table": ref('obt'),
        "columns": [],
        "alias": "DIM_hosts",
        "join_condition": "GOLD_obt.host_id = DIM_hosts.host_id"
    }
] %}

SELECT
{% for col in configs[0].columns %}
    {{ col }}{% if not loop.last %},{% endif %}
{% endfor %}

FROM {{ configs[0].table }} AS {{ configs[0].alias }}

{% for config in configs[1:] %}
LEFT JOIN {{ config.table }} AS {{ config.alias }}
    ON {{ config.join_condition }}
{% endfor %}
