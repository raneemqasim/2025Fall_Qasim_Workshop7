#CREATING TABLES
CREATE TABLE Dealerships(
	dealership_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(50),
    phone VARCHAR(12));
    
CREATE TABLE Vehicles(
	vin INT PRIMARY KEY,
    year INT,
    make VARCHAR(50),
    model VARCHAR(50),
    vehicle_type VARCHAR(50),
    color VARCHAR(50),
    odometer INT,
    price INT,
    sold BIT);

CREATE TABLE Inventory(
dealership_id INT,
FOREIGN KEY (dealership_id) REFERENCES Dealerships(dealership_id),
vin INT,
FOREIGN KEY (vin) REFERENCES Vehicles(vin));

CREATE TABLE Sales_Contracts(
sales_contract_id INT AUTO_INCREMENT PRIMARY KEY,
date DATE,
customer_name VARCHAR(50),
customer_email VARCHAR(100),
sales_tax_amount DECIMAL(10,2),
recording_fee DECIMAL(10,2),
processing_fee DECIMAL(10,2),
total_price DECIMAL(10,2),
wants_to_finance BIT,
monthly_payment DECIMAL(10,2),
vin INT,
FOREIGN KEY (vin) REFERENCES Vehicles(vin));

CREATE TABLE Lease_Contracts(
lease_contract_id INT AUTO_INCREMENT PRIMARY KEY,
date DATE,
customer_name VARCHAR(50),
customer_email VARCHAR(100),
expected_ending_value DECIMAL(10,2),
lease_fee DECIMAL(10,2),
total_price DECIMAL(10,2),
monthly_payment DECIMAL(10,2),
vin INT,
FOREIGN KEY (vin) REFERENCES Vehicles(vin));

#SAMPLE DATA
-- Insert Dealerships (3 dealerships)
INSERT INTO Dealerships (name, address, phone) VALUES
('Premier Auto Sales', '123 Main Street, Dallas, TX', '214-555-0100'),
('Luxury Motors Inc', '456 Oak Avenue, Fort Worth, TX', '817-555-0200'),
('Budget Car Center', '789 Elm Road, Arlington, TX', '682-555-0300');

-- Insert Vehicles (20 vehicles)
INSERT INTO Vehicles (vin, year, make, model, vehicle_type, color, odometer, price, sold) VALUES
(10001, 2023, 'Toyota', 'Camry', 'Sedan', 'Silver', 15000, 28500, 0),
(10002, 2022, 'Honda', 'AcDealershipscord', 'Sedan', 'Blue', 22000, 26900, 0),
(10003, 2024, 'Ford', 'F-150', 'Truck', 'Black', 5000, 45000, 0),
(10004, 2023, 'Chevrolet', 'Malibu', 'Sedan', 'White', 18000, 25500, 1),
(10005, 2022, 'Tesla', 'Model 3', 'Sedan', 'Red', 30000, 38000, 0),
(10006, 2024, 'BMW', '3 Series', 'Sedan', 'Gray', 8000, 52000, 0),
(10007, 2023, 'Mercedes-Benz', 'C-Class', 'Sedan', 'Black', 12000, 48500, 1),
(10008, 2022, 'Jeep', 'Wrangler', 'SUV', 'Green', 25000, 35000, 0),
(10009, 2024, 'Toyota', 'RAV4', 'SUV', 'Blue', 3000, 32000, 0),
(10010, 2023, 'Mazda', 'CX-5', 'SUV', 'Red', 16000, 29500, 0),
(10011, 2022, 'Nissan', 'Altima', 'Sedan', 'Silver', 28000, 23500, 0),
(10012, 2024, 'Audi', 'Q5', 'SUV', 'White', 6000, 54000, 0),
(10013, 2023, 'Volkswagen', 'Jetta', 'Sedan', 'Gray', 14000, 24000, 0),
(10014, 2022, 'Subaru', 'Outback', 'SUV', 'Blue', 32000, 31000, 0),
(10015, 2024, 'Hyundai', 'Tucson', 'SUV', 'Black', 4000, 28500, 0),
(10016, 2023, 'Kia', 'Sorento', 'SUV', 'Silver', 19000, 33500, 0),
(10017, 2022, 'Dodge', 'Charger', 'Sedan', 'Red', 26000, 34500, 1),
(10018, 2024, 'Lexus', 'ES 350', 'Sedan', 'White', 7000, 49000, 0),
(10019, 2023, 'Acura', 'TLX', 'Sedan', 'Blue', 11000, 42000, 0),
(10020, 2022, 'GMC', 'Sierra', 'Truck', 'Black', 35000, 43000, 0);

-- Insert Inventory (distribute vehicles across dealerships)
INSERT INTO Inventory (dealership_id, vin) VALUES
-- Premier Auto Sales (dealership_id = 1)
(1, 10001),
(1, 10002),
(1, 10003),
(1, 10004),
(1, 10005),
(1, 10006),
(1, 10007),
(1, 10008),
-- Luxury Motors Inc (dealership_id = 2)
(2, 10009),
(2, 10010),
(2, 10011),
(2, 10012),
(2, 10013),
(2, 10018),
(2, 10019),
-- Budget Car Center (dealership_id = 3)
(3, 10014),
(3, 10015),
(3, 10016),
(3, 10017),
(3, 10020);

-- Insert Sales Contracts (3 sales contracts for sold vehicles)
INSERT INTO Sales_Contracts (date, customer_name, customer_email, sales_tax_amount, recording_fee, processing_fee, total_price, wants_to_finance, monthly_payment, vin) VALUES
('2024-11-15', 'John Smith', 'john.smith@email.com', 2040.00, 50.00, 295.00, 27885.00, 1, 520.00, 10004),
('2024-11-18', 'Sarah Johnson', 'sarah.j@email.com', 3880.00, 50.00, 295.00, 52725.00, 1, 875.00, 10007),
('2024-11-19', 'Michael Brown', 'mbrown@email.com', 2760.00, 50.00, 295.00, 37605.00, 0, 0.00, 10017);

-- Insert Lease Contracts (2 lease contracts)
INSERT INTO Lease_Contracts (date, customer_name, customer_email, expected_ending_value, lease_fee, total_price, monthly_payment, vin) VALUES
('2024-11-16', 'Emily Davis', 'emily.davis@email.com', 31200.00, 2600.00, 34800.00, 450.00, 10012),
('2024-11-20', 'David Wilson', 'dwilson@email.com', 29400.00, 2450.00, 31850.00, 425.00, 10018);

#TEST QUERIES
#1. Get all dealerships
SELECT *
FROM Dealerships;

#2. Find all vehicles for a specific dealership
SELECT vin
FROM Inventory
WHERE dealership_id = 1;

#3. Find a car by VIN
SELECT *
FROM Vehicles
WHERE vin = 10004;

#4. Find the dealership where a certain car is located, by VIN
SELECT name, address, phone, vin
FROM cardealership.Dealerships
JOIN Inventory ON Dealerships.dealership_id = Inventory.dealership_id;

#5. Find all Dealerships that have a certain car type (i.e. Red Ford Mustang)
SELECT *
FROM Dealerships
JOIN Inventory ON Dealerships.dealership_id = Inventory.dealership_id
JOIN Vehicles ON Inventory.vin = Vehicles.vin
WHERE Vehicles.make = 'Toyota' AND Vehicles.model = 'Camry' AND Vehicles.color = 'Silver';

#6. Get all sales information for a specific dealer for a specific date range
SELECT *
FROM Sales_Contracts
JOIN Inventory ON Sales_Contracts.vin = Inventory.vin
JOIN Dealerships ON Inventory.dealership_id = Dealerships.dealership_id
WHERE Dealerships.dealership_id = '1' AND Sales_Contracts.date BETWEEN '2024-01-01' AND '2025-01-01';

