create database logistics_db;
use logistics_db;
-- regions table
CREATE TABLE Regions (
    RegionID INT PRIMARY KEY,
    RegionName VARCHAR(50)
);
-- hubs table
CREATE TABLE Hubs (
    HubID INT PRIMARY KEY,
    HubName VARCHAR(100),
    RegionID INT,
    City VARCHAR(50),

    FOREIGN KEY (RegionID)
    REFERENCES Regions(RegionID)
);
-- carriers
CREATE TABLE Carriers (
    CarrierID INT PRIMARY KEY,
    CarrierName VARCHAR(100),
    CarrierType VARCHAR(50)
);
-- customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Email VARCHAR(100)
);
-- employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Designation VARCHAR(50),
    HubID INT,
    ManagerID INT NULL,

    FOREIGN KEY (HubID)
    REFERENCES Hubs(HubID),

    FOREIGN KEY (ManagerID)
    REFERENCES Employees(EmployeeID)
);
-- shipments
CREATE TABLE Shipments (
    ShipmentID INT PRIMARY KEY,
    CustomerID INT,
    CarrierID INT,
    OriginHubID INT,
    DestinationHubID INT,
    ShipmentDate DATE,
    ExpectedDeliveryDate DATE,
    ActualDeliveryDate DATE NULL,
    ShipmentStatus VARCHAR(30),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY (CarrierID)
    REFERENCES Carriers(CarrierID),

    FOREIGN KEY (OriginHubID)
    REFERENCES Hubs(HubID),

    FOREIGN KEY (DestinationHubID)
    REFERENCES Hubs(HubID)
);
-- delivery events
CREATE TABLE DeliveryEvents (
    EventID INT PRIMARY KEY,
    ShipmentID INT,
    EventType VARCHAR(50),
    EventDate DATETIME,
    EventLocation VARCHAR(100),

    FOREIGN KEY (ShipmentID)
    REFERENCES Shipments(ShipmentID)
);
-- hub routes
CREATE TABLE HubRoutes (
    RouteID INT PRIMARY KEY,
    FromHubID INT,
    ToHubID INT,

    FOREIGN KEY (FromHubID)
    REFERENCES Hubs(HubID),

    FOREIGN KEY (ToHubID)
    REFERENCES Hubs(HubID)
);
-- inserting
INSERT INTO Regions VALUES
(1, 'South'),
(2, 'North'),
(3, 'West'),
(4, 'East');

INSERT INTO Hubs VALUES
(1, 'Chennai Central', 1, 'Chennai'),
(2, 'Coimbatore Hub', 1, 'Coimbatore'),
(3, 'Bangalore Hub', 1, 'Bangalore'),
(4, 'Delhi Hub', 2, 'Delhi'),
(5, 'Mumbai Hub', 3, 'Mumbai'),
(6, 'Kolkata Hub', 4, 'Kolkata');

INSERT INTO Carriers VALUES
(1, 'BlueDart', 'Express'),
(2, 'Delhivery', 'Standard'),
(3, 'DTDC', 'Express'),
(4, 'India Post', 'Standard');

INSERT INTO Customers VALUES
(1, 'Arun', 'Chennai', 'arun@gmail.com'),
(2, 'Bala', 'Coimbatore', 'bala@gmail.com'),
(3, 'Charan', 'Bangalore', 'charan@gmail.com'),
(4, 'David', 'Delhi', 'david@gmail.com'),
(5, 'Ezhil', 'Mumbai', 'ezhil@gmail.com'),
(6, 'Farhan', 'Kolkata', 'farhan@gmail.com'),
(7, 'Gokul', 'Chennai', 'gokul@gmail.com'),
(8, 'Harish', 'Hyderabad', 'harish@gmail.com');

INSERT INTO Employees VALUES
(1, 'Ramesh', 'Regional Manager', 1, NULL),
(2, 'Suresh', 'Hub Manager', 1, 1),
(3, 'Karthik', 'Delivery Supervisor', 2, 2),
(4, 'Praveen', 'Delivery Executive', 2, 3),
(5, 'Manoj', 'Hub Manager', 3, 1),
(6, 'Vijay', 'Delivery Executive', 3, 5),
(7, 'Rahul', 'Hub Manager', 4, 1),
(8, 'Ajay', 'Delivery Executive', 4, 7),
(9, 'Naveen', 'Hub Manager', 5, 1),
(10, 'Kumar', 'Delivery Executive', 5, 9);

INSERT INTO Shipments VALUES
(101, 1, 1, 1, 2, '2026-09-01', '2026-09-03', '2026-09-03', 'Delivered'),
(102, 2, 2, 1, 3, '2026-09-02', '2026-09-04', '2026-09-07', 'Delivered'),
(103, 3, 1, 2, 3, '2026-09-04', '2026-09-06', '2026-09-06', 'Delivered'),
(104, 4, 3, 3, 4, '2026-09-05', '2026-09-08', '2026-09-12', 'Delivered'),
(105, 5, 2, 4, 5, '2026-09-08', '2026-09-11', '2026-09-13', 'Delivered'),
(106, 6, 4, 5, 2, '2026-09-10', '2026-09-14', '2026-09-14', 'Delivered'),
(107, 7, 3, 1, 5, '2026-09-15', '2026-09-18', '2026-09-23', 'Delivered'),
(108, 8, 1, 3, 2, '2026-09-20', '2026-09-23', '2026-09-24', 'Delivered'),
(109, 1, 2, 4, 3, '2026-09-22', '2026-09-25', '2026-09-25', 'Delivered'),
(110, 2, 3, 5, 1, '2026-09-25', '2026-09-28', '2026-10-02', 'Delivered'),

(111, 3, 1, 1, 4, '2026-10-01', '2026-10-04', '2026-10-04', 'Delivered'),
(112, 4, 2, 2, 5, '2026-10-02', '2026-10-05', '2026-10-09', 'Delivered'),
(113, 5, 3, 3, 1, '2026-10-05', '2026-10-08', '2026-10-10', 'Delivered'),
(114, 6, 1, 4, 2, '2026-10-07', '2026-10-10', '2026-10-10', 'Delivered'),
(115, 7, 4, 5, 3, '2026-10-09', '2026-10-12', '2026-10-17', 'Delivered'),
(116, 8, 2, 1, 5, '2026-10-12', '2026-10-15', '2026-10-16', 'Delivered'),
(117, 1, 3, 2, 4, '2026-10-15', '2026-10-18', '2026-10-18', 'Delivered'),
(118, 2, 1, 3, 5, '2026-10-18', '2026-10-21', '2026-10-26', 'Delivered'),
(119, 3, 2, 4, 1, '2026-10-20', '2026-10-23', NULL, 'In Transit'),
(120, 4, 3, 5, 2, '2026-10-22', '2026-10-25', '2026-10-25', 'Delivered');

INSERT INTO DeliveryEvents VALUES
(1, 101, 'Picked Up', '2026-09-01 09:00', 'Chennai'),
(2, 101, 'Arrived At Hub', '2026-09-02 10:00', 'Coimbatore'),
(3, 101, 'Delivered', '2026-09-03 15:00', 'Coimbatore'),

(4, 102, 'Picked Up', '2026-09-02 10:00', 'Chennai'),
(5, 102, 'Delayed', '2026-09-05 12:00', 'Bangalore'),
(6, 102, 'Delivered', '2026-09-07 16:00', 'Bangalore'),

(7, 103, 'Picked Up', '2026-09-04 09:00', 'Coimbatore'),
(8, 103, 'Delivered', '2026-09-06 14:00', 'Bangalore'),

(9, 104, 'Picked Up', '2026-09-05 08:00', 'Bangalore'),
(10, 104, 'Delayed', '2026-09-10 11:00', 'Delhi'),
(11, 104, 'Delivered', '2026-09-12 17:00', 'Delhi'),

(12, 105, 'Picked Up', '2026-09-08 10:00', 'Delhi'),
(13, 105, 'Delivered', '2026-09-13 15:00', 'Mumbai'),

(14, 106, 'Picked Up', '2026-09-10 09:00', 'Mumbai'),
(15, 106, 'Delivered', '2026-09-14 13:00', 'Coimbatore'),

(16, 107, 'Picked Up', '2026-09-15 09:00', 'Chennai'),
(17, 107, 'Delayed', '2026-09-21 11:00', 'Mumbai'),
(18, 107, 'Delivered', '2026-09-23 18:00', 'Mumbai'),

(19, 108, 'Picked Up', '2026-09-20 10:00', 'Bangalore'),
(20, 108, 'Delivered', '2026-09-24 14:00', 'Coimbatore'),

(21, 109, 'Picked Up', '2026-09-22 09:00', 'Delhi'),
(22, 109, 'Delivered', '2026-09-25 15:00', 'Bangalore'),

(23, 110, 'Picked Up', '2026-09-25 10:00', 'Mumbai'),
(24, 110, 'Delayed', '2026-10-01 11:00', 'Chennai'),
(25, 110, 'Delivered', '2026-10-02 16:00', 'Chennai'),

(26, 111, 'Picked Up', '2026-10-01 09:00', 'Chennai'),
(27, 111, 'Delivered', '2026-10-04 15:00', 'Delhi'),

(28, 112, 'Picked Up', '2026-10-02 10:00', 'Coimbatore'),
(29, 112, 'Delayed', '2026-10-07 11:00', 'Mumbai'),
(30, 112, 'Delivered', '2026-10-09 16:00', 'Mumbai'),

(31, 113, 'Picked Up', '2026-10-05 09:00', 'Bangalore'),
(32, 113, 'Delivered', '2026-10-10 15:00', 'Chennai'),

(33, 114, 'Picked Up', '2026-10-07 10:00', 'Delhi'),
(34, 114, 'Delivered', '2026-10-10 14:00', 'Coimbatore'),

(35, 115, 'Picked Up', '2026-10-09 09:00', 'Mumbai'),
(36, 115, 'Delayed', '2026-10-15 11:00', 'Bangalore'),
(37, 115, 'Delivered', '2026-10-17 17:00', 'Bangalore'),

(38, 116, 'Picked Up', '2026-10-12 09:00', 'Chennai'),
(39, 116, 'Delivered', '2026-10-16 15:00', 'Mumbai'),

(40, 117, 'Picked Up', '2026-10-15 10:00', 'Coimbatore'),
(41, 117, 'Delivered', '2026-10-18 16:00', 'Delhi'),

(42, 118, 'Picked Up', '2026-10-18 09:00', 'Bangalore'),
(43, 118, 'Delayed', '2026-10-24 11:00', 'Mumbai'),
(44, 118, 'Delivered', '2026-10-26 17:00', 'Mumbai'),

(45, 119, 'Picked Up', '2026-10-20 10:00', 'Delhi'),
(46, 119, 'In Transit', '2026-10-22 12:00', 'Chennai'),

(47, 120, 'Picked Up', '2026-10-22 09:00', 'Mumbai'),
(48, 120, 'Delivered', '2026-10-25 15:00', 'Coimbatore');

INSERT INTO HubRoutes VALUES
(1, 1, 2),
(2, 1, 3),
(3, 2, 4),
(4, 2, 5),
(5, 3, 5),
(6, 5, 6);

select * from regions;
select * from hubs;
select * from carriers;
select * from customers;
select * from employees;
select * from shipments;
select * from hubroutes;
select * from deliveryevents;

--Display all shipments with carrier names
SELECT
    s.ShipmentID,
    s.ShipmentStatus,
    c.CarrierName,
    s.ShipmentDate
FROM Shipments s
INNER JOIN Carriers c
    ON s.CarrierID = c.CarrierID;

--Display shipment details with origin and destination hub names
SELECT
    s.ShipmentID,
    h.HubName AS OriginHub,
    h1.HubName AS DestinationHub,
    s.ShipmentStatus
FROM Shipments s
INNER JOIN Hubs h
    ON s.OriginHubID = h.HubID
INNER JOIN Hubs h1
    ON s.DestinationHubID = h1.HubID;

--Find shipments delayed by more than two days with carrier names
SELECT
    s.ShipmentID,
    c.CarrierName,
    s.ExpectedDeliveryDate,
    s.ActualDeliveryDate,
    DATEDIFF(
        DAY,
        s.ExpectedDeliveryDate,
        s.ActualDeliveryDate
    ) AS DelayDays
FROM Shipments s
INNER JOIN Carriers c
    ON s.CarrierID = c.CarrierID
WHERE s.ActualDeliveryDate >
      DATEADD(DAY, 2, s.ExpectedDeliveryDate);

--Find hubs with no outbound shipments
SELECT
    h.HubID,
    h.HubName,
    h.City
FROM Hubs h
LEFT JOIN Shipments s
    ON h.HubID = s.OriginHubID
WHERE s.ShipmentID IS NULL;

--Find employees with their supervisors
SELECT
    e.EmployeeID,
    e.EmployeeName,
    m.EmployeeName AS SupervisorName
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerID = m.EmployeeID
where m.employeeName is not null

--Use EXISTS, ANY and ALL with correlated subqueries to find carriers whose average delay is above the overall average.
SELECT
    c.CarrierID,
    c.CarrierName
FROM Carriers c
WHERE EXISTS
(
    SELECT 1
    FROM Shipments s
    WHERE s.CarrierID = c.CarrierID
      AND s.ActualDeliveryDate IS NOT NULL
    GROUP BY s.CarrierID
    HAVING AVG(
        CAST(
            DATEDIFF(
                DAY,
                s.ExpectedDeliveryDate,
                s.ActualDeliveryDate
            ) AS DECIMAL(10,2)
        )
    ) >
    (
        SELECT AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    ExpectedDeliveryDate,
                    ActualDeliveryDate
                ) AS DECIMAL(10,2)
            )
        )
        FROM Shipments
        WHERE ActualDeliveryDate IS NOT NULL
    )
);

SELECT
    c.CarrierID,
    c.CarrierName
FROM Carriers c
WHERE
(
    SELECT AVG(
        CAST(
            DATEDIFF(
                DAY,
                s.ExpectedDeliveryDate,
                s.ActualDeliveryDate
            ) AS DECIMAL(10,2)
        )
    )
    FROM Shipments s
    WHERE s.CarrierID = c.CarrierID
      AND s.ActualDeliveryDate IS NOT NULL
)
>
ANY
(
    SELECT AVG(
        CAST(
            DATEDIFF(
                DAY,
                ExpectedDeliveryDate,
                ActualDeliveryDate
            ) AS DECIMAL(10,2)
        )
    )
    FROM Shipments
    WHERE ActualDeliveryDate IS NOT NULL
);
--Use UNION, INTERSECT and EXCEPT to compare the hubs served in two consecutive months.
INSERT INTO Shipments
(
    CustomerID,
    CarrierID,
    OriginHubID,
    DestinationHubID,
    ShipmentDate,
    ExpectedDeliveryDate,
    ActualDeliveryDate,
    ShipmentStatus
)
VALUES
(1, 1, 1, 3, '2026-12-02', '2026-12-05', '2026-12-06', 'Delivered'),
(2, 2, 2, 4, '2026-12-05', '2026-12-08', '2026-12-08', 'Delivered'),
(3, 3, 3, 5, '2026-12-10', '2026-12-13', '2026-12-10', 'In Transit'),
(4, 4, 4, 1, '2026-12-15', '2026-12-18', '2026-12-15', 'Pending');

--Create a ranked performance report of carriers per region using RANK, DENSE_RANK and NTILE.

WITH CarrierPerformance AS
(
    SELECT
        r.RegionName,
        c.CarrierID,
        c.CarrierName,

        AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    s.ExpectedDeliveryDate,
                    s.ActualDeliveryDate
                ) AS DECIMAL(10,2)
            )
        ) AS AverageDelay

    FROM dbo.Shipments s

    INNER JOIN dbo.Carriers c
        ON s.CarrierID = c.CarrierID

    INNER JOIN dbo.Hubs h
        ON s.OriginHubID = h.HubID

    INNER JOIN dbo.Regions r
        ON h.RegionID = r.RegionID

    WHERE s.ActualDeliveryDate IS NOT NULL

    GROUP BY
        r.RegionName,
        c.CarrierID,
        c.CarrierName
)

SELECT
    RegionName,
    CarrierID,
    CarrierName,
    AverageDelay,

    RANK() OVER
    (
        PARTITION BY RegionName
        ORDER BY AverageDelay ASC
    ) AS CarrierRank,

    DENSE_RANK() OVER
    (
        PARTITION BY RegionName
        ORDER BY AverageDelay ASC
    ) AS DenseRank,

    NTILE(4) OVER
    (
        PARTITION BY RegionName
        ORDER BY AverageDelay ASC
    ) AS PerformanceQuartile

FROM CarrierPerformance

ORDER BY
    RegionName,
    AverageDelay;
