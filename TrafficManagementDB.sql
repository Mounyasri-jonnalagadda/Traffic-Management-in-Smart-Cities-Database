-- =============================================================================
-- Traffic Management in Smart Cities Database
-- Complete MySQL Database Project
-- =============================================================================

-- =============================================================================
-- SECTION 1: DATABASE SETUP
-- =============================================================================

-- Drop and create the database
DROP DATABASE IF EXISTS TrafficManagementDB;

CREATE DATABASE TrafficManagementDB;

USE TrafficManagementDB;

-- =============================================================================
-- SECTION 2: TABLE DESIGN
-- =============================================================================

-- Table: Vehicle
-- Stores information about vehicles registered in the traffic system
CREATE TABLE Vehicle (
    Vehicle_ID INT AUTO_INCREMENT PRIMARY KEY,
    Number_Plate VARCHAR(20) UNIQUE NOT NULL,
    Owner_Name VARCHAR(100) NOT NULL,
    Vehicle_Type ENUM('Car', 'Truck', 'Bike', 'Bus', 'Motorcycle') NOT NULL
);

-- Table: Traffic_Signal
-- Stores traffic signal information and their current status
CREATE TABLE Traffic_Signal (
    Signal_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL,
    Status ENUM('Red', 'Green', 'Yellow') NOT NULL,
    Timer INT NOT NULL
);

-- Table: Road
-- Stores road information including name, length, and area
CREATE TABLE Road (
    Road_ID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Length DECIMAL(10, 2) NOT NULL,
    Area VARCHAR(100) NOT NULL
);

-- Table: Sensor
-- Stores sensor information for monitoring roads
CREATE TABLE Sensor (
    Sensor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL,
    Type VARCHAR(50) NOT NULL,
    Road_ID INT NOT NULL,
    FOREIGN KEY (Road_ID) REFERENCES Road(Road_ID)
);

-- Table: Violation
-- Stores traffic violation records with fine details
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

-- =============================================================================
-- SECTION 3: DATA INSERTION
-- =============================================================================

-- Insert data into Vehicle table (7 records)
INSERT INTO Vehicle (Number_Plate, Owner_Name, Vehicle_Type) VALUES
('ABC-1234', 'John Smith', 'Car'),
('XYZ-5678', 'Sarah Johnson', 'Car'),
('DEF-9012', 'Mike Williams', 'Truck'),
('GHI-3456', 'Emily Brown', 'Bike'),
('JKL-7890', 'David Lee', 'Bus'),
('MNO-2345', 'Lisa Anderson', 'Motorcycle'),
('PQR-6789', 'Robert Martinez', 'Car');

-- Insert data into Traffic_Signal table (7 records)
INSERT INTO Traffic_Signal (Location, Status, Timer) VALUES
('Main Street & 5th Avenue', 'Green', 60),
('Downtown Intersection', 'Red', 45),
('Highway Exit 12', 'Green', 30),
('School Zone - Oak Street', 'Red', 20),
('Bridge Junction', 'Yellow', 5),
('Market Square', 'Green', 55),
('Industrial Area', 'Red', 40);

-- Insert data into Road table (7 records)
INSERT INTO Road (Name, Length, Area) VALUES
('Main Street', 5.50, 'Downtown'),
('Oak Avenue', 3.25, 'Westside'),
('Highway 101', 25.00, 'Outskirts'),
('Bridge Road', 2.75, 'Central'),
('Industrial Boulevard', 8.00, 'Industrial Zone'),
('School Zone Road', 1.50, 'Educational District'),
('Market Street', 4.20, 'Commercial Area');

-- Insert data into Sensor table (7 records)
INSERT INTO Sensor (Location, Type, Road_ID) VALUES
('Main Street - North Entry', 'Speed Camera', 1),
('Oak Avenue - Mid Point', 'Traffic Counter', 2),
('Highway 101 - Mile Marker 15', 'Weight Sensor', 3),
('Bridge Road - Entry', 'Speed Camera', 4),
('Industrial Boulevard - Gate 1', 'Traffic Counter', 5),
('School Zone - Entrance', 'Motion Sensor', 6),
('Market Street - Central', 'Speed Camera', 7);

-- Insert data into Violation table (10 records)
INSERT INTO Violation (Vehicle_ID, Signal_ID, Type, Fine_Amount, Date) VALUES
(1, 2, 'Red Light Violation', 150.00, '2026-01-15 10:30:00'),
(2, 4, 'Speeding', 200.00, '2026-01-16 14:20:00'),
(3, 2, 'Red Light Violation', 150.00, '2026-01-17 09:15:00'),
(1, 5, 'Wrong Way Driving', 300.00, '2026-01-18 16:45:00'),
(4, 4, 'Speeding', 200.00, '2026-01-19 11:00:00'),
(5, 2, 'Red Light Violation', 150.00, '2026-01-20 13:30:00'),
(2, 7, 'Illegal Parking', 100.00, '2026-01-21 15:00:00'),
(6, 4, 'Speeding', 200.00, '2026-01-22 10:45:00'),
(7, 2, 'Red Light Violation', 150.00, '2026-01-23 12:20:00'),
(3, 5, 'Wrong Way Driving', 300.00, '2026-01-24 17:30:00');

-- =============================================================================
-- SECTION 4: BASIC QUERIES
-- =============================================================================

-- Query 4.1: Display all data from Vehicle table
-- Purpose: Retrieve complete vehicle information
SELECT * FROM Vehicle;

-- Query 4.2: Display all data from Traffic_Signal table
-- Purpose: Retrieve complete traffic signal information
SELECT * FROM Traffic_Signal;

-- Query 4.3: Display all data from Road table
-- Purpose: Retrieve complete road information
SELECT * FROM Road;

-- Query 4.4: Display all data from Sensor table
-- Purpose: Retrieve complete sensor information
SELECT * FROM Sensor;

-- Query 4.5: Display all data from Violation table
-- Purpose: Retrieve complete violation records
SELECT * FROM Violation;

-- Query 4.6: Retrieve all violations
-- Purpose: Get all violation details with all columns
SELECT 
    Violation_ID,
    Vehicle_ID,
    Signal_ID,
    Type,
    Fine_Amount,
    Date
FROM Violation;

-- Query 4.7: Retrieve all vehicles
-- Purpose: Get all vehicle details
SELECT 
    Vehicle_ID,
    Number_Plate,
    Owner_Name,
    Vehicle_Type
FROM Vehicle;

-- =============================================================================
-- SECTION 5: ANALYTICAL QUERIES
-- =============================================================================

-- Query 5.1: Find total fine collected
-- Purpose: Calculate the total amount of fines collected from all violations
SELECT 
    SUM(Fine_Amount) AS Total_Fine_Collected
FROM Violation;

-- Query 5.2: Find vehicle with highest number of violations
-- Purpose: Identify the vehicle that has committed the most violations
SELECT 
    v.Vehicle_ID,
    v.Number_Plate,
    v.Owner_Name,
    COUNT(viol.Violation_ID) AS Total_Violations
FROM Vehicle v
INNER JOIN Violation viol ON v.Vehicle_ID = viol.Vehicle_ID
GROUP BY v.Vehicle_ID, v.Number_Plate, v.Owner_Name
ORDER BY Total_Violations DESC
LIMIT 1;

-- Query 5.3: Find signal with most violations
-- Purpose: Identify the traffic signal location with the highest violation count
SELECT 
    ts.Signal_ID,
    ts.Location,
    COUNT(viol.Violation_ID) AS Total_Violations
FROM Traffic_Signal ts
INNER JOIN Violation viol ON ts.Signal_ID = viol.Signal_ID
GROUP BY ts.Signal_ID, ts.Location
ORDER BY Total_Violations DESC
LIMIT 1;

-- Query 5.4: Find average fine per violation type
-- Purpose: Calculate the average fine amount for each type of violation
SELECT 
    Type AS Violation_Type,
    AVG(Fine_Amount) AS Average_Fine
FROM Violation
GROUP BY Type;

-- =============================================================================
-- SECTION 6: JOIN QUERIES
-- =============================================================================

-- Query 6.1: Display vehicle number plate with violation details
-- Purpose: Show vehicle information along with their violation records
SELECT 
    v.Number_Plate,
    v.Owner_Name,
    v.Vehicle_Type,
    viol.Violation_ID,
    viol.Type AS Violation_Type,
    viol.Fine_Amount,
    viol.Date AS Violation_Date
FROM Vehicle v
INNER JOIN Violation viol ON v.Vehicle_ID = viol.Vehicle_ID
ORDER BY viol.Date DESC;

-- Query 6.2: Show roads monitored by sensors
-- Purpose: Display which roads have sensors installed for monitoring
SELECT 
    r.Road_ID,
    r.Name AS Road_Name,
    r.Length,
    r.Area,
    s.Sensor_ID,
    s.Location AS Sensor_Location,
    s.Type AS Sensor_Type
FROM Road r
INNER JOIN Sensor s ON r.Road_ID = s.Road_ID
ORDER BY r.Road_ID;

-- Query 6.3: Show sensor details with road names
-- Purpose: Get complete sensor information along with associated road details
SELECT 
    s.Sensor_ID,
    s.Location AS Sensor_Location,
    s.Type AS Sensor_Type,
    r.Name AS Road_Name,
    r.Length,
    r.Area AS Road_Area
FROM Sensor s
INNER JOIN Road r ON s.Road_ID = r.Road_ID
ORDER BY s.Sensor_ID;

-- =============================================================================
-- SECTION 7: ADVANCED QUERIES
-- =============================================================================

-- Query 7.1: Group violations by type
-- Purpose: Count and sum fines for each violation type
SELECT 
    Type AS Violation_Type,
    COUNT(*) AS Total_Count,
    SUM(Fine_Amount) AS Total_Fine_Amount,
    AVG(Fine_Amount) AS Average_Fine
FROM Violation
GROUP BY Type
ORDER BY Total_Count DESC;

-- Query 7.2: Count number of violations per vehicle
-- Purpose: Get violation count for each vehicle
SELECT 
    v.Vehicle_ID,
    v.Number_Plate,
    v.Owner_Name,
    COUNT(viol.Violation_ID) AS Violation_Count
FROM Vehicle v
LEFT JOIN Violation viol ON v.Vehicle_ID = viol.Vehicle_ID
GROUP BY v.Vehicle_ID, v.Number_Plate, v.Owner_Name
ORDER BY Violation_Count DESC;

-- Query 7.3: Order vehicles by violation count descending
-- Purpose: Rank vehicles based on their violation history
SELECT 
    v.Vehicle_ID,
    v.Number_Plate,
    v.Owner_Name,
    v.Vehicle_Type,
    COUNT(viol.Violation_ID) AS Total_Violations,
    SUM(viol.Fine_Amount) AS Total_Fines
FROM Vehicle v
LEFT JOIN Violation viol ON v.Vehicle_ID = viol.Vehicle_ID
GROUP BY v.Vehicle_ID, v.Number_Plate, v.Owner_Name, v.Vehicle_Type
ORDER BY Total_Violations DESC, Total_Fines DESC;

-- =============================================================================
-- END OF SQL SCRIPT
-- =============================================================================