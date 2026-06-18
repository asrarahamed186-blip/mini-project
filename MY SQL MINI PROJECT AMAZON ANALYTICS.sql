-- AMAZON FRESH ANALYTICS
-- Vinsup Skill Academy, Coimbatore

CREATE DATABASE IF NOT EXISTS amazon_fresh_db;
USE amazon_fresh_db;


-- ─── TABLES ───────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS Customers (
    CustomerID  INT          NOT NULL AUTO_INCREMENT,
    Name        VARCHAR(100) NOT NULL UNIQUE,
    Age         INT          NOT NULL,
    Gender      VARCHAR(10),
    City        VARCHAR(100),
    State       VARCHAR(100),
    Country     VARCHAR(100),
    SignupDate  DATE,
    PrimeMember BOOLEAN      DEFAULT FALSE,
    PRIMARY KEY (CustomerID),
    CHECK (Age > 18)
);

CREATE TABLE IF NOT EXISTS Suppliers (
    SupplierID    INT          NOT NULL AUTO_INCREMENT,
    SupplierName  VARCHAR(200) NOT NULL,
    City          VARCHAR(100),
    State         VARCHAR(100),
    ContactNumber VARCHAR(20),
    PRIMARY KEY (SupplierID)
);

CREATE TABLE IF NOT EXISTS Products (
    ProductID     INT           NOT NULL AUTO_INCREMENT,
    ProductName   VARCHAR(200)  NOT NULL,
    Category      VARCHAR(100),
    SubCategory   VARCHAR(100),
    Price         DECIMAL(10,2) NOT NULL,
    StockQuantity INT           DEFAULT 0,
    SupplierID    INT,
    PRIMARY KEY (ProductID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

CREATE TABLE IF NOT EXISTS Orders (
    OrderID     INT           NOT NULL AUTO_INCREMENT,
    CustomerID  INT           NOT NULL,
    OrderDate   DATE          NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (OrderID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE IF NOT EXISTS OrderDetails (
    OrderDetailID INT           NOT NULL AUTO_INCREMENT,
    OrderID       INT           NOT NULL,
    ProductID     INT           NOT NULL,
    Quantity      INT           NOT NULL,
    Subtotal      DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (OrderDetailID),
    FOREIGN KEY (OrderID)   REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE IF NOT EXISTS Reviews (
    ReviewID   INT     NOT NULL AUTO_INCREMENT,
    ProductID  INT     NOT NULL,
    CustomerID INT     NOT NULL,
    Rating     TINYINT NOT NULL,
    ReviewText TEXT,
    ReviewDate DATE,
    PRIMARY KEY (ReviewID),
    FOREIGN KEY (ProductID)  REFERENCES Products(ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    CHECK (Rating BETWEEN 1 AND 5)
);


-- ─── SAMPLE DATA ──────────────────────────────────────────

INSERT INTO Suppliers (SupplierName, City, State, ContactNumber) VALUES
(FreshFarm Suppliers,  Mumbai,     Maharashtra, 9000000001),
(GreenLeaf Agro,       Chennai,    Tamil Nadu,  9000000002),
(HarvestTime Co.,      Bangalore,  Karnataka,   9000000003),
(DailyNeeds Wholesale, Delhi,      Delhi,       9000000004),
(SunRise Food Traders, Coimbatore, Tamil Nadu,  9000000005);

INSERT INTO Products (ProductName, Category, SubCategory, Price, StockQuantity, SupplierID) VALUES
(Alphonso Mangoes,      Fruits,     Tropical,    250.00,  200, 1),
(Baby Spinach,          Vegetables, Leafy,        45.00,  500, 2),
(Full Cream Milk 1L,    Dairy,      Milk,         65.00, 1000, 3),
(Basmati Rice 5kg,      Grains,     Rice,        320.00,  300, 4),
(Cold Pressed Olive Oil,Oils,       Cooking Oil, 799.00,  150, 5),
(Organic Tomatoes,      Vegetables, Salads,       55.00,  600, 2),
(Greek Yogurt 500g,     Dairy,      Yogurt,      120.00,  250, 3),
(Whole Wheat Bread,     Bakery,     Bread,        60.00,  400, 4),
(Pomegranate,           Fruits,     Seasonal,    180.00,  120, 1),
(Green Tea Bags 25pk,   Beverages,  Tea,         150.00,  350, 5);

INSERT INTO Customers (Name, Age, Gender, City, State, Country, SignupDate, PrimeMember) VALUES
(Arjun Sharma,  29, Male,   Mumbai,     Maharashtra, India, 2022-01-15, TRUE),
(Priya Nair,    34, Female, Chennai,    Tamil Nadu,  India, 2022-03-10, TRUE),
(Ravi Kumar,    42, Male,   Bangalore,  Karnataka,   India, 2021-11-20, FALSE),
(Anita Singh,   27, Female, Delhi,      Delhi,       India, 2023-05-05, TRUE),
(Suresh Menon,  55, Male,   Coimbatore, Tamil Nadu,  India, 2021-08-30, FALSE),
(Divya Iyer,    31, Female, Mumbai,     Maharashtra, India, 2022-07-14, TRUE),
(Kartik Patel,  38, Male,   Ahmedabad,  Gujarat,     India, 2023-01-22, FALSE),
(Meena Reddy,   45, Female, Hyderabad,  Telangana,   India, 2022-09-09, TRUE),
(Vijay Bose,    25, Male,   Kolkata,    West Bengal, India, 2023-02-17, FALSE),
(Lakshmi Devi,  50, Female, Chennai,    Tamil Nadu,  India, 2021-12-01, TRUE);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, 2024-01-10, 1250.00),
(2, 2024-01-15, 3450.00),
(3, 2023-12-20,  875.00),
(4, 2024-02-01, 6200.00),
(5, 2024-02-10,  430.00),
(6, 2024-03-05, 2100.00),
(1, 2024-03-15,  980.00),
(2, 2024-04-20, 5500.00),
(7, 2024-05-01,  760.00),
(8, 2024-05-15, 4300.00);

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Subtotal) VALUES
(1,  1, 2,  500.00),
(1,  3, 5,  325.00),
(2,  4, 3,  960.00),
(2,  5, 2, 1598.00),
(3,  2, 8,  360.00),
(4,  5, 5, 3995.00),
(4,  7, 2,  240.00),
(5,  8, 3,  180.00),
(6,  9, 5,  900.00),
(7,  1, 3,  750.00),
(8,  4, 5, 1600.00),
(9,  6, 4,  220.00),
(10, 7, 6,  720.00);

INSERT INTO Reviews (ProductID, CustomerID, Rating, ReviewDate) VALUES
(1,  1, 5, 2024-01-12),
(2,  3, 4, 2023-12-22),
(3,  2, 5, 2024-01-16),
(4,  4, 4, 2024-02-05),
(5,  6, 3, 2024-03-07),
(1,  5, 4, 2024-02-11),
(7,  8, 5, 2024-05-18),
(9,  9, 2, 2024-05-03),
(6,  7, 4, 2024-05-02),
(3, 10, 5, 2022-01-05);


-- ─── UPDATE & DELETE ──────────────────────────────────────

UPDATE Products SET StockQuantity = StockQuantity - 50 WHERE ProductID = 1;

DELETE FROM Suppliers WHERE City = Delhi;


-- ─── BASIC QUERIES ────────────────────────────────────────

SELECT CustomerID, Name, City, PrimeMember
FROM Customers WHERE City = Chennai;

SELECT ProductID, ProductName, Price, StockQuantity
FROM Products WHERE Category = Fruits;


-- ─── CLAUSES & AGGREGATIONS ───────────────────────────────

-- Orders after 2024-01-01
SELECT o.OrderID, c.Name, o.OrderDate, o.TotalAmount
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE o.OrderDate > 2024-01-01
ORDER BY o.OrderDate;

-- Products with avg rating > 4
SELECT p.ProductName, AVG(r.Rating) AS AvgRating, COUNT(r.ReviewID) AS TotalReviews
FROM Products p
JOIN Reviews r ON p.ProductID = r.ProductID
GROUP BY p.ProductID, p.ProductName
HAVING AVG(r.Rating) > 4
ORDER BY AvgRating DESC;

-- Products ranked by total revenue
SELECT p.ProductName, p.Category,
       SUM(od.Quantity) AS TotalUnitsSold,
       SUM(od.Subtotal) AS TotalRevenue
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName, p.Category
ORDER BY TotalRevenue DESC;


-- ─── HIGH-VALUE CUSTOMERS ─────────────────────────────────

SELECT c.CustomerID, c.Name, c.City,
       SUM(o.TotalAmount) AS TotalSpending,
       RANK() OVER (ORDER BY SUM(o.TotalAmount) DESC) AS SpendingRank
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name, c.City
ORDER BY TotalSpending DESC;

SELECT c.Name, c.City, SUM(o.TotalAmount) AS TotalSpending
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.Name, c.City
HAVING SUM(o.TotalAmount) > 5000
ORDER BY TotalSpending DESC;


-- ─── JOINS & AGGREGATIONS ─────────────────────────────────

-- Revenue per order
SELECT o.OrderID, c.Name AS CustomerName, o.OrderDate,
       SUM(od.Subtotal) AS TotalRevenue
FROM Orders o
JOIN Customers c    ON o.CustomerID = c.CustomerID
JOIN OrderDetails od ON o.OrderID   = od.OrderID
GROUP BY o.OrderID, c.Name, o.OrderDate
ORDER BY TotalRevenue DESC;

-- Most orders in 2024
SELECT c.Name, c.City, COUNT(o.OrderID) AS OrderCount
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE YEAR(o.OrderDate) = 2024
GROUP BY c.CustomerID, c.Name, c.City
ORDER BY OrderCount DESC LIMIT 5;

-- Supplier with most stock
SELECT s.SupplierName, s.City,
       COUNT(p.ProductID)   AS TotalProducts,
       SUM(p.StockQuantity) AS TotalStock
FROM Suppliers s
JOIN Products p ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierID, s.SupplierName, s.City
ORDER BY TotalStock DESC LIMIT 1;


-- ─── NORMALIZATION (3NF) ──────────────────────────────────

CREATE TABLE IF NOT EXISTS Categories (
    CategoryID      INT          NOT NULL AUTO_INCREMENT,
    CategoryName    VARCHAR(100) NOT NULL,
    SubCategoryName VARCHAR(100),
    PRIMARY KEY (CategoryID)
);

INSERT INTO Categories (CategoryName, SubCategoryName)
SELECT DISTINCT Category, SubCategory FROM Products WHERE Category IS NOT NULL;

ALTER TABLE Products ADD COLUMN CategoryID INT;
ALTER TABLE Products ADD FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID);

UPDATE Products p
JOIN Categories c ON p.Category = c.CategoryName AND p.SubCategory = c.SubCategoryName
SET p.CategoryID = c.CategoryID;


-- ─── SUBQUERIES ───────────────────────────────────────────

-- Top 3 products by revenue
SELECT ProductName, Category, TotalRevenue FROM (
    SELECT p.ProductID, p.ProductName, p.Category,
           SUM(od.Subtotal) AS TotalRevenue
    FROM Products p
    JOIN OrderDetails od ON p.ProductID = od.ProductID
    GROUP BY p.ProductID, p.ProductName, p.Category
) AS RevenueRanked
ORDER BY TotalRevenue DESC LIMIT 3;

-- Customers with no orders
SELECT CustomerID, Name, City, SignupDate
FROM Customers
WHERE CustomerID NOT IN (SELECT DISTINCT CustomerID FROM Orders)
ORDER BY Name;


-- ─── BUSINESS INSIGHTS ────────────────────────────────────

-- Cities with most Prime members
SELECT City, State,
       COUNT(*) AS TotalCustomers,
       SUM(CASE WHEN PrimeMember = TRUE THEN 1 ELSE 0 END) AS PrimeMembers,
       ROUND(SUM(CASE WHEN PrimeMember = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS PrimePct
FROM Customers
GROUP BY City, State
HAVING COUNT(*) >= 2
ORDER BY PrimeMembers DESC LIMIT 10;

-- Top 3 most ordered categories
SELECT p.Category,
       COUNT(od.OrderDetailID) AS OrderFrequency,
       SUM(od.Quantity)        AS TotalUnits,
       SUM(od.Subtotal)        AS TotalRevenue
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.Category
ORDER BY OrderFrequency DESC LIMIT 3;


-- ─── TRANSACTIONS ─────────────────────────────────────────

START TRANSACTION;
    INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES (1, CURDATE(), 1500.00);
    INSERT INTO OrderDetails (OrderID, ProductID, Quantity, Subtotal) VALUES (LAST_INSERT_ID(), 3, 10, 650.00);
    UPDATE Products SET StockQuantity = StockQuantity - 10 WHERE ProductID = 3;
COMMIT;

START TRANSACTION;
    UPDATE Products SET StockQuantity = StockQuantity - 5 WHERE ProductID = 1;
    SAVEPOINT sp_after_stock_update;
    UPDATE Products SET Price = Price * 1.05 WHERE Category = Fruits;
    -- ROLLBACK TO sp_after_stock_update;
COMMIT;