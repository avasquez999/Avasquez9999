WITH TRIPS AS (

    SELECT
        RIDE_ID,
        DATE(STARTED_AT) AS TRIP_DATE,
        START_STATION_ID,
        END_STATION_ID,
        MEMBER_CASUAL,
        TIMESTAMPDIFF(
            SECOND,
            STARTED_AT,
            ENDED_AT
        ) AS TRIP_DURATION_SECONDS

    FROM {{ ref('stg_bike') }}

    WHERE RIDE_ID IS NOT NULL
)

SELECT *
FROM TRIPS