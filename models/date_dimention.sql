WITH cte AS (
    SELECT
        STARTED_AT,
        DATE(STARTED_AT) AS DATE_STARTED_AT,
        HOUR(STARTED_AT) AS HOUR_STARTED_AT,

        CASE
            WHEN DAYNAME(STARTED_AT) IN ('Sat', 'Sun')
            THEN 'WEEKEND'
            ELSE 'BUSINESSDAY'
        END AS DAY_TYPE,

        CASE
            WHEN MONTH(STARTED_AT) IN (12, 1, 2)
                THEN 'WINTER'
            WHEN MONTH(STARTED_AT) IN (3, 4, 5)
                THEN 'SPRING'
            WHEN MONTH(STARTED_AT) IN (6, 7, 8)
                THEN 'SUMMER'
            ELSE 'FALL'
        END AS STATION_OF_YEAR

    FROM {{ ref('stg_bike') }}
    WHERE STARTED_AT IS NOT NULL
)

SELECT *
FROM cte