-- Query 1: Select Database

USE uber_analysis;

-- Query 2: Preview Dataset

SELECT *
FROM `uber request data`
LIMIT 10;

-- Query 3: Check Available Tables

SHOW TABLES;

-- Query 4: Count Total Requests

SELECT COUNT(*) AS total_requests
FROM `uber request data`;

-- Query 5: Dataset Structure

DESCRIBE `uber request data`;

-- Query 6: Preview Request Timestamps

SELECT `Request timestamp`
FROM `uber request data`
LIMIT 10;

-- Query 7: Convert Request Timestamp

SELECT
    `Request timestamp`,
    CASE
        WHEN `Request timestamp` LIKE '%-%'
        THEN STR_TO_DATE(`Request timestamp`, '%d-%m-%Y %H:%i:%s')
        ELSE STR_TO_DATE(`Request timestamp`, '%d/%m/%Y %H:%i')
    END AS converted_timestamp
FROM `uber request data`
LIMIT 10;

-- Query 8: Ride Status Summary

SELECT
    Status,
    COUNT(*) AS total_requests,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM `uber request data`), 2)
        AS percentage
FROM `uber request data`
GROUP BY Status;

-- Query 9: Ride Requests by Pickup Point

SELECT
    `Pickup point`,
    COUNT(*) AS total_requests
FROM `uber request data`
GROUP BY `Pickup point`
ORDER BY total_requests DESC;

-- Query 10: Ride Status by Pickup Point

SELECT
    `Pickup point`,
    Status,
    COUNT(*) AS total_requests
FROM `uber request data`
GROUP BY `Pickup point`, Status
ORDER BY `Pickup point`, total_requests DESC;

-- Query 11: Hourly Ride Demand

SELECT
    HOUR(
        CASE
            WHEN `Request timestamp` LIKE '%-%'
            THEN STR_TO_DATE(`Request timestamp`, '%d-%m-%Y %H:%i:%s')
            ELSE STR_TO_DATE(`Request timestamp`, '%d/%m/%Y %H:%i')
        END
    ) AS request_hour,
    COUNT(*) AS total_requests
FROM `uber request data`
GROUP BY request_hour
ORDER BY request_hour;

-- Query 12: Ride Status by Hour

SELECT
    HOUR(
        CASE
            WHEN `Request timestamp` LIKE '%-%'
            THEN STR_TO_DATE(`Request timestamp`, '%d-%m-%Y %H:%i:%s')
            ELSE STR_TO_DATE(`Request timestamp`, '%d/%m/%Y %H:%i')
        END
    ) AS request_hour,
    Status,
    COUNT(*) AS total_requests
FROM `uber request data`
GROUP BY request_hour, Status
ORDER BY request_hour, Status;

-- Query 13: Ride Status Percentage

SELECT
    Status,
    COUNT(*) AS total_requests,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM `uber request data`), 2)
        AS percentage
FROM `uber request data`
GROUP BY Status
ORDER BY percentage DESC;