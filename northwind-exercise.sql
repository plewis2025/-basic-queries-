-- 01. What is the name of the table that holds the items Northwind sells?
SHOW TABLES;
-- Answer: Products

-- 02. List product id, product name, and unit price of every product
SELECT ProductID, ProductName, UnitPrice
FROM Products;

-- 03. Same list, ordered ascending by price
SELECT ProductID, ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice ASC;

-- 04. Products with unit price <= $7.50
SELECT ProductID, ProductName, UnitPrice
FROM Products
WHERE UnitPrice <= 7.50;

-- 05. Products with >=100 units in stock, ordered descending by price
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM Products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

-- 06. Same as #5, but tie-breaker by product name ascending
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM Products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, ProductName ASC;

-- 07. Products with no units in stock but >=1 on backorder
SELECT ProductID, ProductName, UnitsInStock, UnitsOnOrder
FROM Products
WHERE UnitsInStock = 0 AND UnitsOnOrder > 0
ORDER BY ProductName ASC;

-- 08. What is the name of the table that holds categories?
SHOW TABLES;
-- Answer: Categories

-- 09. List all columns and rows of categories; find seafood category id
SELECT *
FROM Categories;
-- Seafood has CategoryID = 8

-- 10. List all seafood items
SELECT ProductID, ProductName, UnitPrice
FROM Products
WHERE CategoryID = (
    SELECT CategoryID FROM Categories WHERE CategoryName = 'Seafood'
);

-- 11. First and last names of all employees
SELECT FirstName, LastName
FROM Employees;

-- 12. Employees with "manager" in their titles
SELECT FirstName, LastName, Title
FROM Employees
WHERE Title LIKE '%Manager%';

-- 13. Distinct job titles
SELECT DISTINCT Title
FROM Employees;

-- 14. Employees with salary between 2000 and 2500
-- (Note: Only works if your Northwind version has a Salary column)
SELECT *
FROM Employees
WHERE Salary BETWEEN 2000 AND 2500;

-- 15. All supplier information
SELECT *
FROM Suppliers;

-- 16. Items supplied by "Tokyo Traders"
SELECT p.ProductID, p.ProductName, s.CompanyName
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.CompanyName = 'Tokyo Traders';