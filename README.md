# Traffic Management in Smart Cities Database

A comprehensive MySQL database project for managing traffic in smart cities, including vehicle registration, traffic signals, road monitoring, sensors, and violation tracking.

## 📁 Project Structure

```
New folder (6)/
├── README.md                    # This file
├── TrafficManagementDB.sql      # Complete MySQL database script
└── DATABASE_DOCUMENTATION.md    # Detailed database documentation
```

## 🚀 Quick Start

### Prerequisites
- MySQL Server 5.7 or higher
- MySQL Workbench (optional, for GUI)

### Installation

1. **Open MySQL Workbench** or any MySQL client

2. **Load the SQL script**
   - File → Open Script → Select `TrafficManagementDB.sql`

3. **Execute the script**
   - Click "Execute" (Ctrl+Shift+Enter) or run the entire script

4. **Verify the database**
   ```sql
   USE TrafficManagementDB;
   SHOW TABLES;
   ```

## 📊 Database Schema

### Tables Overview

| Table | Primary Key | Foreign Keys | Records |
|-------|-------------|--------------|---------|
| Vehicle | Vehicle_ID | - | 7 |
| Traffic_Signal | Signal_ID | - | 7 |
| Road | Road_ID | - | 7 |
| Sensor | Sensor_ID | Road_ID | 7 |
| Violation | Violation_ID | Vehicle_ID, Signal_ID | 10 |

### Entity Relationships

```
Vehicle (1) ──────────< (N) Violation
Traffic_Signal (1) ──< (N) Violation
Road (1) ────────────< (N) Sensor
```

## 🔍 Query Categories

### Section 4: Basic Queries
- Display all data from each table
- Retrieve all violations
- Retrieve all vehicles

### Section 5: Analytical Queries
- Total fine collected
- Vehicle with highest violations
- Signal with most violations
- Average fine per violation type

### Section 6: JOIN Queries
- Vehicle number plate with violation details
- Roads monitored by sensors
- Sensor details with road names

### Section 7: Advanced Queries
- Group violations by type
- Count violations per vehicle
- Order vehicles by violation count

## 💡 Sample Queries

### Find Total Fine Collected
```sql
SELECT SUM(Fine_Amount) AS Total_Fine_Collected FROM Violation;
```

### Find Vehicle with Most Violations
```sql
SELECT v.Number_Plate, COUNT(*) AS Total_Violations
FROM Vehicle v
INNER JOIN Violation viol ON v.Vehicle_ID = viol.Vehicle_ID
GROUP BY v.Vehicle_ID, v.Number_Plate
ORDER BY Total_Violations DESC
LIMIT 1;
```

### Show Roads with Sensors
```sql
SELECT r.Name AS Road_Name, s.Location AS Sensor_Location, s.Type
FROM Road r
INNER JOIN Sensor s ON r.Road_ID = s.Road_ID;
```

## 📋 Violation Types

| Type | Fine Amount |
|------|-------------|
| Red Light Violation | $150.00 |
| Speeding | $200.00 |
| Wrong Way Driving | $300.00 |
| Illegal Parking | $100.00 |

## 🔧 Configuration

### Database Name
- `TrafficManagementDB`

### Character Set
- `utf8mb4`

### Collation
- `utf8mb4_unicode_ci`

## 📝 License

This project is for educational purposes.

## 👤 Author

Created for Smart City Traffic Management System demonstration.

## 📅 Last Updated

April 23, 2026