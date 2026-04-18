/* Used ChatGPT to help with debugging */

SELECT
    CONCAT(location, '-', System.Timestamp()) AS id,
    location,
    System.Timestamp() AS windowEnd,
    AVG(iceThickness) AS AvgIceThickness,
    MIN(iceThickness) AS MinIceThickness,
    MAX(iceThickness) AS MaxIceThickness,
    AVG(surfaceTemp) AS AvgSurfaceTemperature,
    MIN(surfaceTemp) AS MinSurfaceTemperature,
    MAX(surfaceTemp) AS MaxSurfaceTemperature,
    MAX(snowAccumulation) AS MaxSnowAccumulation,
    AVG(externalTemp) AS AvgExternalTemperature,
    COUNT(*) as Count,
    CASE
        WHEN AVG(iceThickness) >= 30 AND AVG(surfaceTemp) <= -2 THEN 'Safe'
        WHEN AVG(iceThickness) >= 25 AND AVG(surfaceTemp) <= 0 THEN 'Caution'
        ELSE 'Unsafe'
    END AS safetyStatus
INTO output
FROM cst8916iot
TIMESTAMP BY EventEnqueuedUtcTime
GROUP BY
    location,
    TumblingWindow(minute, 5)


SELECT
    CONCAT(location, '-', System.Timestamp()) AS id,
    location,
    System.Timestamp() AS windowEnd,
    AVG(iceThickness) AS AvgIceThickness,
    MIN(iceThickness) AS MinIceThickness,
    MAX(iceThickness) AS MaxIceThickness,
    AVG(surfaceTemp) AS AvgSurfaceTemperature,
    MIN(surfaceTemp) AS MinSurfaceTemperature,
    MAX(surfaceTemp) AS MaxSurfaceTemperature,
    MAX(snowAccumulation) AS MaxSnowAccumulation,
    AVG(externalTemp) AS AvgExternalTemperature,
    COUNT(*) as Count,
    CASE
        WHEN AVG(iceThickness) >= 30 AND AVG(surfaceTemp) <= -2 THEN 'Safe'
        WHEN AVG(iceThickness) >= 25 AND AVG(surfaceTemp) <= 0 THEN 'Caution'
        ELSE 'Unsafe'
    END AS safetyStatus
INTO archive
FROM cst8916iot
TIMESTAMP BY EventEnqueuedUtcTime
GROUP BY
    location,
    TumblingWindow(minute, 5)