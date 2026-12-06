WITH BIKE AS (

    SELECT DISTINCT
        START_STATION_ID AS station_id,
        START_STATION_NAME AS station_name,
        START_LAT AS station_lat,
        START_LNG AS start_station_lng

    FROM {{ ref('stg_bike') }}

    WHERE RIDE_ID IS NOT NULL

)

SELECT *
FROM BIKE