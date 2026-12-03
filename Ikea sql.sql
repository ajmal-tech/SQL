CREATE DATABASE retails_dash;

USE retails_dash;

SELECT *
FROM   [online_retail_II page 1];

SELECT *
FROM   [online_retail_II page 2];

---Combine both tables and covert datatype ---
SELECT Invoice,
       StockCode,
       Description,
       Quantity,
       COALESCE (TRY_CONVERT (DATETIME2, InvoiceDate, 120), TRY_CONVERT (DATETIME2, InvoiceDate, 105), TRY_CONVERT (DATETIME2, InvoiceDate, 103)) AS InvoiceDate,
       TRY_CONVERT (DECIMAL (10, 2), Price) AS Price,
       Customer_ID,
       Country
INTO   dbo.RetailCombined
FROM   (SELECT *
        FROM   [online_retail_II page 1]
        UNION ALL
        SELECT *
        FROM   [online_retail_II page 2]) AS Retail;

SELECT *
FROM   RetailCombined;

SELECT COUNT(*) AS missingid
FROM   retailcombined
WHERE  Customer_ID IS NULL;

----check nagetive or zero quantity 
SELECT COUNT(*) AS neg_quantity
FROM   RetailCombined
WHERE  Quantity <= 0;

---- exact dublicate rows 
SELECT   Invoice,
         StockCode,
         Description,
         Quantity,
         InvoiceDate,
         Price,
         Customer_ID,
         Country,
         COUNT(*) AS dublicate
FROM     RetailCombined
GROUP BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
HAVING   COUNT(*) > 1;

---remove dublicate from table
WITH   dublicate
AS     (SELECT *,
               ROW_NUMBER() OVER (PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country ORDER BY (SELECT NULL)) AS rownum
        FROM   RetailCombined)
SELECT Invoice,
       StockCode,
       Description,
       Quantity,
       InvoiceDate,
       Price,
       Customer_ID,
       Country
INTO   retail_cleaned
FROM   dublicate
WHERE  rownum = 1;

SELECT *
FROM   retail_cleaned;

SELECT *
FROM   RetailCombined;