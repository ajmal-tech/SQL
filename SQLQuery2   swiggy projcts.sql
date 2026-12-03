SELECT TOP (1000) [category_id],
                  [category]
FROM   [Swiggy database].[dbo].[dim_category];

USE [Swiggy database];

SELECT *
FROM   Swiggy_Data;

--Blank or empty string
SELECT *
FROM   Swiggy_Data
WHERE  State = ''
       OR City = ''
       OR Restaurant_Name = ''
       OR Location = ''
       OR Category = ''
       OR Dish_Name = ''; --or Price_INR ='' or Rating = '' or Rating_Count=''

SELECT *
FROM   dim_date;

CREATE TABLE dim_dish (
    dish_id   INT           IDENTITY (1, 1) PRIMARY KEY,
    Dish_Name VARCHAR (200)
);

---Fact table--
CREATE TABLE fact_siwggy_order (
    Order_id      INT             IDENTITY (1, 1) PRIMARY KEY,
    date_id       INT            ,
    price_INR     DECIMAL (10, 2),
    rating        DECIMAL (4, 2) ,
    rating_count  INT            ,
    loaction_id   INT            ,
    restaurant_id INT            ,
    category_id   INT            ,
    dish_id       INT            ,
    FOREIGN KEY (loaction_id) REFERENCES dim_date (date_id),
    FOREIGN KEY (restaurant_id) REFERENCES dim_restaurant (restaurant_id),
    FOREIGN KEY (category_id) REFERENCES dim_category (category_id),
    FOREIGN KEY (dish_id) REFERENCES dim_dish (dish_id),
    FOREIGN KEY (date_id) REFERENCES dim_date (date_id)
);

SELECT *
FROM   fact_siwggy_order;

----Insert the data in  tables 
SELECT *
FROM   dim_date;

SELECT *
FROM   Swiggy_Data;

INSERT INTO dim_date (date_id, Full_Date, Year, Month, Month_Name, Quarter, Day, Week)
SELECT DISTINCT CAST (CONVERT (VARCHAR (8), Order_Date, 112) AS INT),
                Order_Date,
                YEAR(Order_Date),
                MONTH(Order_Date),
                DATENAME(MONTH, Order_Date),
                DATEPART(QUARTER, Order_Date),
                DAY(Order_Date),
                DATEPART(WEEK, Order_Date)
FROM   Swiggy_Data
WHERE  Order_Date IS NOT NULL
       AND CAST (CONVERT (VARCHAR (8), Order_Date, 112) AS INT) NOT IN (SELECT date_id
                                                                        FROM   dim_date);

---EXEC sp_help` is a built-in SQL Server command that displays detailed information about any database object—such as columns, data types, primary keys, identity properties, and constraints.
EXECUTE sp_help 'dim_date';

EXECUTE sp_pkeys @table_name = 'dim_date';

----insert data intto dim_location table 
SELECT *
FROM   dim_location;

INSERT INTO dim_location (loaction_id, state, City, loaction)
SELECT   ROW_NUMBER() OVER (ORDER BY State, City, Location) AS loaction_id,
         State,
         City,
         Location
FROM     swiggy_data
GROUP BY State, City, Location; -- Replaces DISTINCT when using window functions