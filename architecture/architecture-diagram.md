```mermaid
flowchart TB

    subgraph Sensors
        A1[Dow's Lake Sensor]
        A2[Fifth Avenue Sensor]
        A3[NAC Sensor]
    end

    A1 --> B[Azure IoT Hub]
    A2 --> B
    A3 --> B

    B --> C[Azure Stream Analytics]

    C -->|Aggregated Output| D[Azure Cosmos DB]
    C -->|Archive Output| E[Azure Blob Storage]

    D --> F[Node.js Backend API]
    F --> G[React Dashboard]

```