-- E-Commerce Project
CREATE TABLE Customers (...);
CREATE TABLE Products (...);
CREATE TABLE Orders (...);
CREATE TABLE OrderDetails (...);

-- Queries
SELECT o.OrderID, c.Name, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID;