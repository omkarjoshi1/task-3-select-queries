-- Task 3

USE ecommercedb;
SHOW TABLES;

-- 1) Select all rows (returns every column)
SELECT * FROM Users;

-- 2) Select specific columns (projection)
SELECT UserID, Name, Email FROM Users;

-- 3) Simple condition
SELECT ProductID, Name, Price FROM Products WHERE Price > 1000;

-- 4) AND / OR combinations
SELECT OrderID, UserID, Status FROM Orders
WHERE Status = 'Placed' AND TotalAmount > 500;

-- 5) LIKE examples
SELECT ProductID, Name FROM Products WHERE Name LIKE '%phone%';

-- 6) IS NULL and IS NOT NULL
SELECT UserID, Name FROM Users WHERE Email IS NULL;

-- 7) BETWEEN
SELECT ProductID, Name, Price FROM Products WHERE Price BETWEEN 500 AND 2000;

-- 8) IN vs =
SELECT ProductID, Name FROM Products WHERE CategoryID IN (1, 3);

-- 9) ORDER BY + LIMIT
SELECT OrderID, UserID, OrderDate, TotalAmount
FROM Orders
ORDER BY OrderDate DESC
LIMIT 10;

-- 10) DISTINCT
SELECT DISTINCT Status FROM Orders;

-- 11) Alias example and join users + orders
SELECT u.Name AS CustomerName, o.OrderID, o.TotalAmount
FROM Orders o
JOIN Users u ON o.UserID = u.UserID
ORDER BY o.OrderDate DESC;

-- 12) Order details: join orderitems + products + orders + users
SELECT o.OrderID, u.Name AS Customer, p.Name AS Product, oi.Quantity, oi.Price
FROM OrderItems oi
JOIN Orders o ON oi.OrderID = o.OrderID
JOIN Users u ON o.UserID = u.UserID
JOIN Products p ON oi.ProductID = p.ProductID
WHERE o.OrderID = 1;

-- 13) Count products per category
SELECT c.CategoryName, COUNT(p.ProductID) AS ProductCount
FROM Categories c
LEFT JOIN Products p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryName;

-- 14) Sales total per order (sum of item price * qty)
SELECT o.OrderID, SUM(oi.Quantity * oi.Price) AS CalculatedTotal
FROM Orders o
JOIN OrderItems oi ON o.OrderID = oi.OrderID
GROUP BY o.OrderID
HAVING CalculatedTotal > 1000;




