CREATE DATABASE FleetFlowDB;
USE FleetFlowDB;

--CREATE TABLES
CREATE TABLE Vehicle(
VehicleID INT IDENTITY(1,1) PRIMARY KEY,
PlateNumber VARCHAR(20) UNIQUE NOT NULL,
Category VARCHAR(30),
Make VARCHAR(50),
Model VARCHAR(50),
Mileage INT DEFAULT 0,
BranchID INT,
Status VARCHAR(20) DEFAULT 'Available'
);
GO

CREATE TABLE Branche(
BranchID INT IDENTITY(1,1) PRIMARY KEY,
BranchName VARCHAR(100),
City VARCHAR(50)
);
GO

CREATE TABLE Customer(
CustomerID INT IDENTITY(1,1) PRIMARY KEY,
FirstName VARCHAR(50),
LastName VARCHAR(50),
LicenseNumber VARCHAR(30) UNIQUE,
Phone VARCHAR(20)
);
GO

CREATE TABLE Rental(
RentalID INT IDENTITY(1,1) PRIMARY KEY,
VehicleID INT FOREIGN KEY REFERENCES Vehicle(VehicleID),
CustomerID INT FOREIGN KEY REFERENCES Customer(CustomerID),
StartDate DATE NOT NULL,
ExpectedReturnDate DATE NOT NULL,
ActualReturnDate DATE,
DailyRate DECIMAL(10,2) CHECK(DailyRate >= 0)
);
GO

CREATE TABLE MaintenanceLog(
LogID INT IDENTITY(1,1) PRIMARY KEY,
VehicleID INT FOREIGN KEY REFERENCES Vehicle(VehicleID),
ServiceDate DATE,
Description VARCHAR(200),
Cost DECIMAL(10, 2)
);
GO

CREATE TABLE Invoice(
InvoiceID INT IDENTITY(1,1) PRIMARY KEY,
RentalID INT FOREIGN KEY REFERENCES Rental(RentalID),
TotalAmount DECIMAL(10,2),
LateFee DECIMAL(10,2) DEFAULT 0,
IssuedDate DATE
);
GO

--INSERT RECORDS

USE FleetFlowDB;
GO

-- 1. Branche: 10 records
INSERT INTO Branche (BranchName, City)
VALUES
('Central Branch', 'Chennai'),
('North Branch', 'Coimbatore'),
('South Branch', 'Madurai'),
('West Branch', 'Salem'),
('East Branch', 'Tiruchirappalli'),
('Airport Branch', 'Bengaluru');
GO

-- 2. Vehicle: 10 records
INSERT INTO Vehicle
(PlateNumber, Category, Make, Model, Mileage, BranchID, Status)
VALUES
('TN01AB1234', 'Car', 'Hyundai', 'Creta', 25000, 1, 'Available'),
('TN02CD5678', 'Car', 'Maruti Suzuki', 'Swift', 18000, 2, 'Available'),
('TN03EF9012', 'Van', 'Force', 'Traveller', 42000, 3, 'Rented'),
('TN04GH3456', 'Light Truck', 'Tata', 'Ace', 55000, 4, 'Available'),
('TN05IJ7890', 'Car', 'Honda', 'City', 32000, 5, 'Maintenance'),
('KA01KL2345', 'Car', 'Toyota', 'Innova', 28000, 6, 'Available'),
('MH01MN6789', 'Van', 'Maruti Suzuki', 'Eeco', 39000, 1, 'Rented'),
('TS01OP1234', 'Light Truck', 'Ashok Leyland', 'Dost', 61000, 2, 'Available'),
('MH02QR5678', 'Car', 'Kia', 'Seltos', 15000, 3, 'Available'),
('KL01ST9012', 'Van', 'Mahindra', 'Supro', 47000, 4, 'Maintenance');
GO

-- 3. Customer: 10 records
INSERT INTO Customer
(FirstName, LastName, LicenseNumber, Phone)
VALUES
('Arun', 'Kumar', 'TN0120200012345', '9876543210'),
('Priya', 'Sharma', 'TN0220190067890', '9876543211'),
('Rahul', 'Menon', 'KL0320210045678', '9876543212'),
('Divya', 'Ravi', 'TN0420180098765', '9876543213'),
('Karthik', 'Rajan', 'KA0520220012345', '9876543214'),
('Sneha', 'Nair', 'KL0620200076543', '9876543215'),
('Vijay', 'Prakash', 'MH0720190034567', '9876543216'),
('Ananya', 'Reddy', 'TS0820210087654', '9876543217'),
('Suresh', 'Babu', 'TN0920170054321', '9876543218'),
('Meera', 'Krishnan', 'KA1020230091234', '9876543219');
GO

-- 4. Rental: Generate 200 records
INSERT INTO Rental
(VehicleID, CustomerID, StartDate, ExpectedReturnDate, ActualReturnDate, DailyRate)
VALUES
(1, 1, '2026-11-01', '2026-11-05', '2026-11-05', 2500.00),
(2, 2, '2026-11-03', '2026-11-07', '2026-11-07', 1800.00),
(3, 3, '2026-11-05', '2026-11-10', NULL, 3200.00),
(4, 4, '2026-11-08', '2026-11-12', '2026-11-12', 1500.00),
(5, 5, '2026-11-10', '2026-11-15', NULL, 2200.00),
(6, 6, '2026-11-12', '2026-11-16', '2026-11-16', 2800.00),
(7, 7, '2026-11-15', '2026-11-20', NULL, 2000.00),
(8, 8, '2026-11-18', '2026-11-22', '2026-11-22', 3000.00),
(9, 9, '2026-11-20', '2026-11-25', NULL, 2400.00),
(10, 10, '2026-11-22', '2026-11-27', '2026-11-27', 1900.00);
GO

-- 5. MaintenanceLog: 10 records
INSERT INTO MaintenanceLog
(VehicleID, ServiceDate, Description, Cost)
VALUES
(1, '2026-01-15', 'Engine oil and filter replacement', 4500.00),
(2, '2026-02-10', 'Brake pad replacement', 3200.00),
(3, '2026-03-05', 'Tyre inspection and replacement', 8500.00),
(4, '2026-03-18', 'Engine servicing', 6200.00),
(5, '2026-04-12', 'Battery replacement', 5800.00),
(6, '2026-05-20', 'Air conditioning service', 2800.00),
(7, '2026-06-08', 'Clutch maintenance', 7500.00),
(8, '2026-07-14', 'Brake system inspection', 4100.00),
(9, '2026-08-22', 'Wheel alignment', 1800.00),
(10, '2026-09-11', 'Full vehicle servicing', 9200.00);
GO

-- 6. Invoice: 10 records
-- Each RentalID references one of the generated Rental records.
INSERT INTO Invoice
(RentalID, TotalAmount, LateFee, IssuedDate)
VALUES
(1, 5000.00, 0.00, '2026-10-01'),
(2, 5400.00, 200.00, '2026-10-03'),
(3, 7500.00, 0.00, '2026-10-05'),
(4, 6400.00, 400.00, '2026-10-07'),
(5, 3600.00, 0.00, '2026-10-09'),
(6, 9600.00, 600.00, '2026-10-11'),
(7, 5000.00, 0.00, '2026-10-13'),
(8, 7200.00, 300.00, '2026-10-15'),
(9, 4500.00, 0.00, '2026-10-17'),
(10, 6800.00, 500.00, '2026-10-19');
GO


--CHECKING WHETHER FOREIGN KEY CONSTRAINTS ARE CORRECT
-- Rentals referencing missing vehicles
SELECT R.*
FROM Rental R
LEFT JOIN Vehicle V ON R.VehicleID = V.VehicleID
WHERE V.VehicleID IS NULL;

-- Rentals referencing missing customers
SELECT R.*
FROM Rental R
LEFT JOIN Customer C ON R.CustomerID = C.CustomerID
WHERE C.CustomerID IS NULL;

-- Maintenance logs referencing missing vehicles
SELECT M.*
FROM MaintenanceLog M
LEFT JOIN Vehicle V ON M.VehicleID = V.VehicleID
WHERE V.VehicleID IS NULL;

-- Invoices referencing missing rentals
SELECT I.*
FROM Invoice I
LEFT JOIN Rental R ON I.RentalID = R.RentalID
WHERE R.RentalID IS NULL;