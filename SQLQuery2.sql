USE Ajmal;

USE AMAZON_DATABASEV11;

USE UNIVERSITY_DATABASE;

SELECT *
FROM   classroom;

SELECT *
FROM   customer;

INSERT  INTO Customer (custid, CustName, Age, City, Salary)
VALUES               (2, 'Jane Smith', 28, 'Chicago', 72000.00),
(3, 'Alex Johnson', 35, 'Houston', 58000.00),
(4, 'Maria Garcia', 42, 'Miami', 81000.00),
(5, 'David Lee', 31, 'Seattle', 92000.00),
(6, 'Sarah Wilson', 26, 'Austin', 64000.00),
(7, 'Michael Brown', 50, 'Denver', 105000.00),
(8, 'Emily Davis', 39, 'Boston', 78000.00),
(9, 'James Taylor', 24, 'San Diego', 52000.00);

ALTER TABLE customer
    ADD email VARCHAR (40);

--If you want to construct emails automatically based on CustName (e.g., lowercasing and removing spaces):
UPDATE customer
SET    email = LOWER(replace(CustName, '', '')) + '@gmail.com';

---LIKE ---  used TO CHECK  1st and  last character by using % ---
-- EX: 's%'1st  character ... 2. '%h'last character. 3. '%m%' used to check character having M.
--     4. __M% is to check 3rd position character 
SELECT *
FROM   classroom
WHERE  name LIKE 's%';

SELECT *
FROM   classroom
WHERE  name LIKE '%h';

SELECT *
FROM   classroom
WHERE  name LIKE '%m%';

SELECT *
FROM   classroom;

SELECT *
FROM   classroom
WHERE  name LIKE '__m%';

---JOINS -- Inner join , left join , right join---
SELECT *
FROM   classroom;

SELECT *
FROM   customer;

----Inner join is shows only matching rows in both table -----
SELECT c.rollno,
       c.house,
       c.grade,
       o.City,
       o.Age,
       o.Salary,
       c.status
FROM   classroom AS c
       INNER JOIN
       customer AS o
       ON o.CustID = c.rollno;

----LEFT JOIN --- returns all rows from left table and matching rows from right table.
---  ( Order of table is important. need to choose what is left table and what is right tble)
SELECT c.rollno,
       c.house,
       c.grade,
       o.City,
       o.Age,
       o.Salary,
       c.status
FROM   classroom AS c
       LEFT OUTER JOIN
       customer AS o
       ON c.rollno = o.CustID;

SELECT *
FROM   classroom;

SELECT *
FROM   customer;

---- RIGHT JOIN -- All the rows return from  right tble and matching rows retuen from left tble.
SELECT c.rollno,
       c.house,
       c.grade,
       o.City,
       o.Age,
       o.Salary,
       c.status
FROM   classroom AS c
       RIGHT OUTER JOIN
       customer AS o
       ON c.rollno = o.CustID;

---- RIGHT JOIN --- Returns all rows from both table -
SELECT c.rollno,
       c.house,
       c.grade,
       o.City,
       o.Age,
       o.Salary,
       c.status
FROM   classroom AS c
       FULL OUTER JOIN
       customer AS o
       ON c.rollno = o.CustID;

---Advace level Joins --- LEFT ANTI JOIN = Returns rows from left tbl no matching from right tbl
--* GET all customer who havnot place any order?? 
SELECT *
FROM   customer AS c
       LEFT OUTER JOIN
       classroom AS o
       ON c.CustID = o.rollno
WHERE  o.rollno IS NULL;

---- right join -- same like left join--
SELECT *
FROM   classroom AS o
       RIGHT OUTER JOIN
       customer AS c
       ON c.CustID = o.rollno
WHERE  o.rollno IS NULL;

---FULL JOIN ---
SELECT *
FROM   customer AS c
       FULL OUTER JOIN
       classroom AS o
       ON c.CustID = o.rollno
WHERE  o.rollno IS NULL
       OR c.CustID IS NULL;

--- Multiple table joins ----
SELECT *
FROM   Product;

SELECT *
FROM   classroom;

SELECT *
FROM   Orders;

SELECT *
FROM   customer;

SELECT o.OrderID,
       o.OrderDate,
       c.CustName AS Customer_Name,
       d.status,
       d.grade,
       p.UnitPrice,
       p.Category
FROM   Orders AS o
       LEFT OUTER JOIN
       customer AS c
       ON o.CustomerID = c.CustID
       LEFT OUTER JOIN
       classroom AS d
       ON o.CustomerID = d.rollno
       LEFT OUTER JOIN
       Product AS p
       ON p.ProductID = o.CustomerID;

---SET OPERATORS---- 1.UNION, 2.UNION ALL, 3.EXCEPT, 4.INTERSECT.----these operators used almost all clauses.
----    like WHERE | JOIN | GROUP BY | HAVING. and ORDER BY is allowed only end of the query.
------------------UNION-- Combine the both tables and  give the unique values--
--------------- Columns and data type and order of columns should be same ---
SELECT CustID AS av
FROM   customer
UNION
SELECT CustomerID
FROM   Orders;

-------------------UNION ALL---used to combine both tbales give result includning dublicates -------
------ Columns and data type and order of columns should be same---
SELECT CustID AS av
FROM   customer
UNION ALL
SELECT CustomerID
FROM   Orders;

------------------EXCEPT----------------------------
SELECT CustID AS av
FROM   customer
EXCEPT
SELECT CustomerID
FROM   Orders;

SELECT *
FROM   Orders;

SELECT *
FROM   customer;

---INTERSECT------- 
--combines the results of two SELECT queries and returns only the distinct rows that appear in both result sets---
SELECT CustID AS av
FROM   customer
INTERSECT
SELECT CustomerID
FROM   Orders;

SELECT [CustID],
       [CustName],
       [Age],
       [City],
       [Salary],
       [email]
FROM   customer
UNION
SELECT [OrderID],
       [CustomerID],
       [OrderDate],
       [TotalAmount],
       [OrderStatus]
FROM   Orders;

----   EXCEPT ------- 
-----Except operator can be used to compare tables to detect discrepencies between database.
------ Columns and data type and order of columns should be same---
---- Concate -- used to combine two columns in one 
SELECT *
FROM   customer;

SELECT CustName,
       Age,
       CONCAT(CustName, '_', Age) AS nameage
FROM   customer;

-----    LEN   ------------
---- Use LEN (or LENGTH, depending on your SQL database) when you need to count the number of characters in a string value or text column.
SELECT *
FROM   customer;

SELECT LEN(City) AS tol
FROM   customer;

--1.UPPER---- converts all characters to upperacse. 2.Lower--- Converts all characters to lowrcase.
--- 3.REMOVE---removes leading and tariling sapces.   4. REPLACE--Replace spacific character with a new character..
--LEFT ---Extarct spacific numbr of characters from start values--
--RIGHT-- Extarct spacific numbr of characters from end values---
SELECT City,
       LEFT(City, 3) AS ask,
       RIGHT(City, 6) AS msk
FROM   customer;

SELECT City,
       RIGHT(City, 6) AS ask
FROM   customer;

---------------------   Substring--------------------------
SELECT City,
       SUBSTRING(City, 3, 6) AS subs
FROM   customer;

SELECT City,
       SUBSTRING(TRIM(City), 3, 6) AS subs
FROM   customer;

---------------------Numeric Functions----------------
SELECT 4.231 AS real_num,
       ROUND(4.231, 2) AS round_1,
       ROUND(4.231, 1) AS round_2,
       ROUND(4.231, 0) AS round_3;

---- ABS-------- return the absulte(positive) value of a number,removing any negative sign.  
SELECT -14,
       ABS(-14),
       ABS(-12);

---------- DATE & TIME FUNCTION-------
---GETDATE()-- Return the current date and time at the moment when the query is executed--.
SELECT *
FROM   Orders;

SELECT OrderID,
       OrderDate,
       '19-09-2026' AS Hordcore,
       GETDATE() AS Today
FROM   Orders;

---- DAY,DATE, MONTH, YEAR, 
SELECT DAY(OrderDate) AS DAY,
       MONTH(OrderDate) AS month,
       HOUR(OrderDate) AS Hour
FROM   Orders;

SELECT YEAR(OrderDate)
FROM   Orders;

SELECT OrderDate,
       MONTH(OrderDate)
FROM   Orders;

--------------DATEPART()----  Return specific part of  a date as a number.---
SELECT OrderDate,
       DATEPART(MONTH, OrderDate) AS M,
       DATEPART(WEEK, OrderDate) AS W
FROM   Orders;

----------------- DATENAME------------------------
SELECT OrderDate,
       DATENAME(MONTH, OrderDate) AS MN,
       DATENAME(WEEKDAY, OrderDate) AS week_day,
       DATENAME(YEAR, OrderDate) AS Year_nam
FROM   Orders;

------------------------DATETRUNC-----------
--------EOMONTH----return the last day of a month---
SELECT OrderDate,
       EOMONTH(OrderDate) AS EOm,
       DATETRUNC(MONTH, OrderDate) AS Start_month
FROM   Orders;

-----How many orders placesd each year----
SELECT   YEAR(OrderDate),
         COUNT(*) AS sales
FROM     Orders
GROUP BY YEAR(OrderDate);

------------How many orders placesd each month----
SELECT   DATENAME(MONTH, OrderDate),
         COUNT(*) AS sales
FROM     Orders
GROUP BY DATENAME(MONTH, OrderDate);

--Show all orders that were placed during the amount of february..---
SELECT *
FROM   Orders
WHERE  MONTH(OrderDate) = 2;

---------------FROMAT---
SELECT OrderDate,
       FORMAT(OrderDate, 'dd/MM/yyy') AS dd
FROM   Orders;

------Show this format ---- Day Wed Feb 2026-----
SELECT OrderDate,
       'Day ' + FORMAT(OrderDate, 'ddd MMM') AS ddmm
FROM   Orders;

---CONVERTS()---Converts a date or time value to a diffrent data type& Formating the value---
SELECT CONVERT (INT, '321') AS string_to_INT,
       CONVERT (DATE, '12-03-2200') AS [string to date];

----CAST---- Cast is used to converts a value to a specified data type.--
SELECT CAST ('1234' AS INT) AS asd;

SELECT Orderdate,
       CAST (OrderDate AS DATETIME) AS date_time
FROM   Orders;

-------------------DATEADD()------------------
-----Adds or substarct a specific time interval to a date.----
SELECT OrderDate,
       DATEADD(Year, 2, Orderdate) AS extenddate
FROM   Orders;

SELECT OrderDate,
       DATEADD(DAY, 4, Orderdate) AS added_day
FROM   Orders;

SELECT OrderDate,
       DATEADD(MONTH, 1, Orderdate) AS added_month
FROM   Orders;

SELECT OrderDate,
       DATEADD(DAY, -4, Orderdate) AS before_day
FROM   Orders;

------DATEDIFF---- Find the diffrence between 2 dates -----
SELECT DATEDIFF(YEAR, '1994-06-16', '2026-09-22') AS birth;

SELECT DATEDIFF(DAY, '1994-06-16', '2026-09-22') AS birth;

SELECT DATEDIFF(MONTH, '1994-06-16', GETDATE()) AS birth;

---- ISDATE()---  use for checking date----
SELECT ISDATE('232') AS date,
       ISDATE('1994-06-16') AS realdate;

----ISNULL()---  Replace NULL with a specific value---
-----COALESCE()--- The COALESCE() function returns the first non-null value in a list of arguments. 
------If all arguments are NULL, it returns NULL.
---------NULLIF --------------
--NULLIF(expr1, expr2) compares two values and returns NULL if they are equal; if they are not equal, it returns expr1.
--Q: find the unitprice each order by dividing by unitprice by Quantity..?
SELECT ProductID,
       UnitPrice,
       StockQuantity,
       UnitPrice / NULLIF (StockQuantity, 0) AS real_price
FROM   Product;

-----CASE STATEMENT---------------
---  In this case statement mainly we use Data transformation.
--Q: Create a report show high Quantity over 100 & medium quantity 41-70 & quantity 40 or less
SELECT   Category,
         SUM(StockQuantity) AS Total_Q
FROM     (SELECT ProductID,
                 Category,
                 StockQuantity,
                 CASE WHEN StockQuantity > 100 THEN 'High' WHEN StockQuantity > 40 THEN 'medium' ELSE 'LOW' END AS level
          FROM   Product) AS t
GROUP BY Category
ORDER BY Total_Q DESC;

---Retrive employee details with gender displyed as full text..  ?
SELECT CustID,
       CustName
FROM   customer;

-------------------BELOW IS QUICK FORM CASE SATEMENT---
SELECT CustID,
       City,
       CASE City WHEN 'Chicago' THEN 'ch' WHEN 'Miami' THEN 'mi' WHEN 'Austin' THEN 'Au' ELSE 'N' END AS atb
FROM   customer;

------WINDOW FUNCTION---
--Find the total sales across orders??
USE AMAZON_DATABASEV11;

SELECT *
FROM   SALES_DATA;

---Total sales for each product??
SELECT   SaleProductID,
         SUM(SaleAmount) AS totalsales
FROM     SALES_DATA
GROUP BY SaleProductID;

----- Here we use over(partition by) for checking each sales id..
SELECT SaleID,
       SaleProductID,
       SUM(saleAmount) OVER (PARTITION BY SaleProductID) AS totalsale
FROM   SALES_DATA;

-------Order by --------
--rank each order based on their sales from highest to lowest 
SELECT SALEID,
       SALEPRODUCTID,
       SALEAMOUNT,
       RANK() OVER (ORDER BY SALEAMOUNT DESC) AS Rank_wise
FROM   SALES_DATA;

---Rank customer based on their total sales
SELECT   SALEID,
         SALEPRODUCTID,
         SUM(SALEAMOUNT) AS Totalsale,
         RANK() OVER (ORDER BY SUM(SALEAMOUNT) DESC) AS Rank_wise
FROM     SALES_DATA
GROUP BY SALEPRODUCTID, SaleID;

----  -----------WINDOW FRAME-------
---Defines a subset of rows within each window that is  relevant for the calculation.
---ROWS BETWEEN 2 PRECEDING AND CURRENT ROW.
--Shortcut is : ROWS 2 PRECEDIN
--/if we use unlimited then we can use *ROWS UNBOUNDED PRECEDING*--
--NOTE** SQL uses default frame, if ORDER BY is used without frame.
SELECT SALEID,
       SaleDate,
       SALEPRODUCTID,
       SALEAMOUNT,
       SUM(SaleAmount) OVER (PARTITION BY SALEID ORDER BY SaleDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS totalsale
FROM   SALES_DATA;

-- check whether any dublicate --
SELECT SALEPRODUCTID,
       COUNT(*) OVER (PARTITION BY SALEPRODUCTID) AS checkdp
FROM   SALES_DATA;

---------------AVG ()  sales each product
SELECT SaleID,
       AVG(SaleAmount) OVER (PARTITION BY SALEID) AS avg_check
FROM   SALES_DATA;

SELECT *
FROM   SALES_DATA;

SELECT SaleID,
       SaleAmount,
       MIN(SaleAmount) OVER (PARTITION BY SaleProductID) AS MIN_SALE
FROM   SALES_DATA;

SELECT SaleID,
       SaleAmount,
       MAX(SaleAmount) OVER (PARTITION BY SaleProductID) AS MIN_SALE
FROM   SALES_DATA;

-----------------------------------------------------------------------------
USE UNIVERSITY_DATABASE;

SELECT *
FROM   PRODS;

SELECT ProductKey,
       ListPrice,
       EnglishProductname,
       MAX(listPrice) OVER () AS max_price,
       MIN(Listprice) OVER () AS min_price,
       MAX(listPrice) OVER (PARTITION BY ProductKey ORDER BY ListPrice DESC) AS max_key,
       MIN(Listprice) OVER (PARTITION BY ProductKey) AS min_key
FROM   PRODS;