# CST8916 - Final Project Assignment: Real-time Monitoring System for Rideau Canal Skateway

## 1. Project Overview

This project implements a **real-time data streaming and visualization system** for monitoring ice conditions on the Rideau Canal Skateway in Ottawa.

The system simulates IoT sensors, processes streaming data using Azure services, stores results, and visualizes them through a web dashboard.

## 2. Student Information

- **Name:** Bosi Chen
- **Student ID:** 041040774
- **Course:** CST8916 - Winter 2026

## 3. Repository Links

- Documentation Repo: *(this repo)*
- Sensor Simulation: https://github.com/bosichen-ac/rideau-canal-sensor-simulation
- Web Dashboard: https://github.com/bosichen-ac/rideau-canal-dashboard

## 4. Video Demonstration

[YouTube Link](https://youtube.com/your-video-link)


## 5. Scenario Overview

### Problem Statement

The Rideau Canal Skateway requires continuous monitoring to ensure safe skating conditions. Manual monitoring is inefficient and cannot provide real-time insights.

### Objectives

- Simulate IoT sensors at three locations
- Process real-time data streams
- Store and archive aggregated results
- Provide a live dashboard for visualization

## 6. System Architecture

### Architecture Diagram

![Architecture Diagram](/architecture/architecture-diagram.png)

### Data Flow

```
IoT Sensor Simulator → Azure IoT Hub → Azure Stream Analytics
                                              ↓
                         ┌────────────────────┴────────────────────┐
                         ↓                                         ↓
                 Azure Cosmos DB                           Azure Blob Storage
                         ↓
                  Web Dashboard (React + Express)
```

### Azure Services Used

- Azure IoT Hub
- Azure Stream Analytics
- Azure Cosmos DB
- Azure Blob Storage
- Azure App Service

## 7. Implementation Overview

### 7.1 IoT Sensor Simulation

Repository:
https://github.com/bosichen-ac/rideau-canal-sensor-simulation

- Simulates 3 devices:
  - Dow's Lake
  - Fifth Avenue
  - NAC
- Sends telemetry every 10 seconds
- Data includes:
  - Ice thickness
  - Surface temperature
  - Snow accumulation
  - External temperature

### 7.2 Azure IoT Hub

- Registered 3 devices
- Receives telemetry messages from simulator
- Verified via metrics and monitoring

### 7.3 Stream Analytics

#### Query (5-minute tumbling window)

```sql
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
GROUP BY location, TumblingWindow(minute, 5);
```

- Outputs:
  - Cosmos DB (live dashboard)
  - Blob Storage (historical archive)

### 7.4 Cosmos DB

- Database: `RideauCanalDB`
- Container: `SensorAggregations`
- Partition Key: `/location`

Stores aggregated sensor data for fast querying.

### 7.5 Blob Storage

- Container: `historical-data`
- Stores JSON files
- Used for long-term archival

### 7.6 Web Dashboard

Repository:
https://github.com/bosichen-ac/rideau-canal-dashboard

#### Backend

- Node.js + Express
- Uses `@azure/cosmos`
- Endpoint:
  - `/api/analytics`

#### Frontend

- React Vite
- Features:
  - Real-time updates (30s interval)
  - Location cards (latest data)
  - Safety status indicators
  - Historical charts (last hour)

### 7.7 Azure App Service Deployment

- Deployed dashboard to Azure App Service
- Environment variables configured in portal
- Backend serves API + frontend build

## 8. Setup Instructions

### Prerequisites

* Azure account
* Node.js (v18+)
* Python (for simulator)

### High-Level Steps

1. Run sensor simulator
2. Configure IoT Hub devices
3. Start Stream Analytics job
4. Verify Cosmos DB data
5. Run dashboard locally or deploy to Azure

Detailed instructions available in each repository.

## 9. Results and Analysis

### Observations

* Data is aggregated every 5 minutes
* System successfully processes real-time telemetry
* Dashboard updates automatically every 30 seconds

### Screenshots

(See `/screenshots/` folder)

## 10. Challenges and Solutions

### Issue: No data in Cosmos DB

- Cause: Stream Analytics job not running
- Solution: Restart job and verify input/output

### Issue: React charts not rendering

- Cause: Chart.js scales not registered
- Solution: Registered required components manually

### Issue: Stale API data

- Cause: No refresh logic
- Solution: Implemented polling every 30 seconds

---

## 11. AI Tools Used

- **Tool:** ChatGPT
- **Purpose:** Debugging and documentation
- **Extent:** Assisted with implementation and explanations
- All code was reviewed and understood before use

---

## 12. References

- Microsoft Azure Documentation
  https://learn.microsoft.com/azure/
- Azure IoT Hub Documentation
  https://learn.microsoft.com/azure/iot-hub/
- Azure Stream Analytics Documentation
  https://learn.microsoft.com/azure/stream-analytics/
- Azure Cosmos DB Documentation
  https://learn.microsoft.com/azure/cosmos-db/
- Azure Blob Storage Documentation
  https://learn.microsoft.com/azure/storage/blobs/
- Node.js Documentation
  https://nodejs.org/
- Express.js Documentation
  https://expressjs.com/
- React Documentation
  https://react.dev/
- Chart.js Documentation
  https://www.chartjs.org/
- Vite Documentation
  https://vitejs.dev/

