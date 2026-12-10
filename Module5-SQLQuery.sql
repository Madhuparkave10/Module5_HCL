
-- MODULE 5: CUSTOMER ORDER TRACKING SYSTEM

-- 1. Create Database
CREATE DATABASE CustomerOrderDB;
GO

-- 2. Select Database
USE CustomerOrderDB;
GO

-- 3. Create Customers Table
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);
GO

-- 4. Insert Customer Records
INSERT INTO Customers (CustomerID, CustomerName, City)
VALUES
(1, 'Madhu', 'Salem'),
(2, 'Prasannaa', 'Erode'),
(3, 'Maha', 'Salem'),
(4, 'Janani', 'Rasipuram');
GO

-- 5. Create Orders Table
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Amount DECIMAL(10,2),

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);
GO

-- 6. Insert Order Records
INSERT INTO Orders (OrderID, CustomerID, OrderDate, Amount)
VALUES
(101, 1, '2026-11-10', 2500.00),
(102, 1, '2026-11-15', 1200.00),
(103, 2, '2026-11-18', 4500.00),
(104, 4, '2026-12-01', 800.00);
GO

-- 7. Task 1: Active Orders (INNER JOIN)
SELECT
    Orders.OrderID,
    Customers.CustomerName,
    Customers.City,
    Orders.Amount
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;
GO

-- 8. Task 2: Inactive Customers (LEFT JOIN)
SELECT
    Customers.CustomerID,
    Customers.CustomerName,
    Customers.City
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;
GO

-- 9. Task 3: Customer Spending Summary
SELECT
    Customers.CustomerName,
    COUNT(Orders.OrderID) AS TotalOrders,
    COALESCE(SUM(Orders.Amount), 0) AS TotalAmountSpent
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerID, Customers.CustomerName;