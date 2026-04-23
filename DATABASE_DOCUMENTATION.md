# Traffic Management Database - Detailed Documentation

## Table of Contents
1. [Database Overview](#database-overview)
2. [Table Specifications](#table-specifications)
3. [Data Dictionary](#data-dictionary)
4. [ER Diagram](#er-diagram)
5. [Sample Data](#sample-data)
6. [Query Reference](#query-reference)

---

## 1. Database Overview

**Database Name:** TrafficManagementDB  
**MySQL Version:** 5.7+  
**Character Set:** utf8mb4  
**Collation:** utf8mb4_unicode_ci

### Purpose
This database manages traffic operations in smart cities, including:
- Vehicle registration and tracking
- Traffic signal management
- Road infrastructure monitoring
- Sensor deployment tracking
- Traffic violation recording and fines

---

## 2. Table Specifications

### 2.1 Vehicle Table

```sql
CREATE TABLE Vehicle (
    Vehicle_ID INT AUTO_INCREMENT PRIMARY KEY,
    Number_Plate VARCHAR(20) UNIQUE NOT NULL,
    Owner_Name VARCHAR(100) NOT NULL,
    Vehicle_Type ENUM('Car', 'Truck', 'Bike', 'Bus', 'Motorcycle') NOT NULL
);
```

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| Vehicle_ID | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| Number_Plate | VARCHAR(20) | UNIQUE, NOT NULL | Vehicle registration plate |
| Owner_Name | VARCHAR(100) | NOT NULL | Vehicle owner name |
| Vehicle_Type | ENUM | NOT NULL | Type of vehicle |

---

### 2.2 Traffic_Signal Table

```sql
CREATE TABLE Traffic_Signal (
    Signal_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL,
    Status ENUM('Red', 'Green', 'Yellow') NOT NULL,
    Timer INT NOT NULL
);
```

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| Signal_ID | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| Location | VARCHAR(100) | NOT NULL | Signal location |
| Status | ENUM | NOT NULL | Current signal status |
| Timer | INT | NOT NULL | Signal timer in seconds |

---

### 2.3 Road Table

```sql
CREATE TABLE Road (
    Road_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Length DECIMAL(10, 2) NOT NULL,
    Area VARCHAR(100) NOT NULL
);
```

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| Road_ID | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| Name | VARCHAR(100) | NOT NULL | Road name |
| Length | DECIMAL(10, 2) | NOT NULL | Road length in km |
| Area | VARCHAR(100) | NOT NULL | Area/district name |

---

### 2.4 Sensor Table

```sql
CREATE TABLE Sensor (
    Sensor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL,
    Type VARCHAR(50) NOT NULL,
    Road_ID INT NOT NULL,
    FOREIGN KEY (Road_ID) REFERENCES Road(Road_ID)
);
```

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| Sensor_ID | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| Location | VARCHAR(100) | NOT NULL | Sensor location |
| Type | VARCHAR(50) | NOT NULL | Sensor type |
| Road_ID | INT | FOREIGN KEY | References Road table |

---

### 2.5 Violation Table

```sql
CREATE TABLE Violation (
    Violation_ID INT AUTO_INCREMENT PRIMARY KEY,
    Vehicle_ID INT NOT NULL,
    Signal_ID INT NOT NULL,
    Type VARCHAR(50) NOT NULL,
    Fine_Amount DECIMAL(10, 2) NOT NULL,
    Date DATETIME NOT NULL,
    FOREIGN KEY (Vehicle_ID) REFERENCES Vehicle(Vehicle_ID),
    FOREIGN KEY (Signal_ID) REFERENCES Traffic_Signal(Signal_ID)
);
```

| Column | Data Type | Constraints | Description |
|--------|-----------|-------------|-------------|
| Violation_ID | INT | PRIMARY KEY, AUTO_INCREMENT | Unique identifier |
| Vehicle_ID | INT | FOREIGN KEY | References Vehicle table |
| Signal_ID | INT | FOREIGN KEY | References Traffic_Signal table |
| Type | VARCHAR(50) | NOT NULL | Type of violation |
| Fine_Amount | DECIMAL(10, 2) | NOT NULL | Fine amount in $ |
| Date | DATETIME | NOT NULL | Date and time of violation |

---

## 3. Data Dictionary

### Vehicle Types
| Type | Description |
|------|-------------|
| Car | Standard passenger vehicle |
| Truck | Commercial truck |
| Bike | Bicycle |
| Bus | Public transportation bus |
| Motorcycle | Two-wheeled motor vehicle |

### Traffic Signal Status
| Status | Description |
|--------|-------------|
| Red | Stop signal |
| Green | Go signal |
| Yellow | Caution signal |

### Sensor Types
| Type | Purpose |
|------|---------|
| Speed Camera | Monitor vehicle speed |
| Traffic Counter | Count vehicle flow |
| Weight Sensor | Measure vehicle weight |
| Motion Sensor | Detect movement |

### Violation Types
| Type | Fine Amount |
|------|-------------|
| Red Light Violation | $150.00 |
| Speeding | $200.00 |
| Wrong Way Driving | $300.00 |
| Illegal Parking | $100.00 |

---

## 4. ER Diagram

```
┌─────────────────┐       ┌──────────────────┐
│    Vehicle     │       │  Traffic_Signal  │
├─────────────────┤       ├──────────────────┤
│ PK Vehicle_ID  │       │ PK Signal_ID     │
│   Number_Plate │       │   Location       │
│   Owner_Name   │       │   Status         │
│   Vehicle_Type │       │   Timer          │
└───────┬─────────┘       └────────┬─────────┘
        │                           │
        │ 1:N                       │ 1:N
        ▼                           ▼
┌─────────────────────────────────────────────┐
│                Violation                    │
├─────────────────────────────────────────────┤
│ PK Violation_ID                             │
│ FK Vehicle_ID ─────────────────────────────│
│ FK Signal_ID ──────────────────────────────│
│   Type                                       │
│   Fine_Amount                                │
│   Date                                       │
└─────────────────────────────────────────────┘

┌─────────────────┐       ┌─────────────────┐
│      Road       │       │    Sensor       │
├─────────────────┤       ├─────────────────┤
│ PK Road_ID     │       │ PK Sensor_ID    │
│   Name         │◄──────│ FK Road_ID      │
│   Length       │  1:N  │   Location      │
│   Area         │       │   Type          │
└─────────────────┘       └─────────────────┘
```

---

## 5. Sample Data

### Vehicle Records
| Vehicle_ID | Number_Plate | Owner_Name | Vehicle_Type |
|------------|---------------|-------------|---------------|
| 1 | ABC-1234 | John Smith | Car |
| 2 | XYZ-5678 | Sarah Johnson | Car |
| 3 | DEF-9012 | Mike Williams | Truck |
| 4 | GHI-3456 | Emily Brown | Bike |
| 5 | JKL-7890 | David Lee | Bus |
| 6 | MNO-2345 | Lisa Anderson | Motorcycle |
| 7 | PQR-6789 | Robert Martinez | Car |

### Traffic Signal Records
| Signal_ID | Location | Status | Timer |
|-----------|----------|--------|-------|
| 1 | Main Street & 5th Avenue | Green | 60 |
| 2 | Downtown Intersection | Red | 45 |
| 3 | Highway Exit 12 | Green | 30 |
| 4 | School Zone - Oak Street | Red | 20 |
| 5 | Bridge Junction | Yellow | 5 |
| 6 | Market Square | Green | 55 |
| 7 | Industrial Area | Red | 40 |

### Road Records
| Road_ID | Name | Length | Area |
|---------|------|--------|------|
| 1 | Main Street | 5.50 | Downtown |
| 2 | Oak Avenue | 3.25 | Westside |
| 3 | Highway 101 | 25.00 | Outskirts |
| 4 | Bridge Road | 2.75 | Central |
| 5 | Industrial Boulevard | 8.00 | Industrial Zone |
| 6 | School Zone Road | 1.50 | Educational District |
| 7 | Market Street | 4.20 | Commercial Area |

---

## 6. Query Reference

### Basic Queries (Section 4)
| Query | Purpose |
|-------|---------|
| 4.1 | SELECT * FROM Vehicle |
| 4.2 | SELECT * FROM Traffic_Signal |
| 4.3 | SELECT * FROM Road |
| 4.4 | SELECT * FROM Sensor |
| 4.5 | SELECT * FROM Violation |
| 4.6 | Retrieve all violations |
| 4.7 | Retrieve all vehicles |

### Analytical Queries (Section 5)
| Query | Purpose |
|-------|---------|
| 5.1 | Total fine collected |
| 5.2 | Vehicle with highest violations |
| 5.3 | Signal with most violations |
| 5.4 | Average fine per violation type |

### JOIN Queries (Section 6)
| Query | Purpose |
|-------|---------|
| 6.1 | Vehicle + Violation details |
| 6.2 | Roads + Sensors |
| 6.3 | Sensor + Road details |

### Advanced Queries (Section 7)
| Query | Purpose |
|-------|---------|
| 7.1 | Group violations by type |
| 7.2 | Count violations per vehicle |
| 7.3 | Order vehicles by violation count |

---

## Indexes

| Table | Index Name | Columns | Type |
|-------|------------|---------|------|
| Vehicle | idx_number_plate | Number_Plate | UNIQUE |
| Vehicle | idx_vehicle_type | Vehicle_Type | INDEX |
| Violation | idx_vehicle_id | Vehicle_ID | INDEX |
| Violation | idx_signal_id | Signal_ID | INDEX |
| Violation | idx_type | Type | INDEX |
| Violation | idx_date | Date | INDEX |

---

*Document Version: 1.0*  
*Last Updated: April 23, 2026*