-- Retail Sales SQL Practice Dataset
-- Compatible with MySQL 8.0+
CREATE DATABASE IF NOT EXISTS RetailSalesDB;
USE RetailSalesDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    JoinDate DATE
);



CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

select * from Products;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    EmployeeID INT,
    OrderDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

select * from Orders;

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

select * from OrderDetails;

-- Load customers.csv into Customers using your SQL client,
-- or use the INSERT statements below.
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (1, 'Asha', 'Chennai', 'India', '2025-01-10');
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (2, 'Rahul', 'Bengaluru', 'India', '2025-02-15');
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (3, 'Priya', 'Mumbai', 'India', '2025-03-20');
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (4, 'John', 'Dubai', 'UAE', '2025-04-05');
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (5, 'Sara', 'Chennai', 'India', '2025-05-12');
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (6, 'Arun', 'Hyderabad', 'India', '2025-06-18');
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (7, 'Meera', 'Dubai', 'UAE', '2025-07-01');
INSERT INTO Customers (CustomerID, CustomerName, City, Country, JoinDate) VALUES (8, 'David', 'Bengaluru', 'India', '2025-08-10');

-- Load products.csv into Products using your SQL client,
-- or use the INSERT statements below.
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (101, 'Laptop', 'Electronics', 55000);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (102, 'Mouse', 'Electronics', 800);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (103, 'Keyboard', 'Electronics', 1500);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (104, 'Office Chair', 'Furniture', 7500);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (105, 'Desk', 'Furniture', 12000);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (106, 'Notebook', 'Stationery', 100);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (107, 'Pen Pack', 'Stationery', 200);
INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES (108, 'Monitor', 'Electronics', 18000);


-- Load orders.csv into Orders using your SQL client,
-- or use the INSERT statements below.
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1001, 1, 201, '2025-09-01', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1002, 2, 202, '2025-09-03', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1003, 3, 201, '2025-09-05', 'Pending');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1004, 1, 203, '2025-09-10', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1005, 4, 202, '2025-09-12', 'Cancelled');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1006, 5, 201, '2025-09-15', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1007, 6, 203, '2025-09-18', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1008, 7, 202, '2025-09-20', 'Pending');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1009, 2, 201, '2025-10-02', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1010, 8, 203, '2025-10-05', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1011, 3, 202, '2025-10-10', 'Completed');
INSERT INTO Orders (OrderID, CustomerID, EmployeeID, OrderDate, Status) VALUES (1012, 5, 201, '2025-10-15', 'Pending');

-- Load order_details.csv into OrderDetails using your SQL client,
-- or use the INSERT statements below.
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (1, 1001, 101, 1, 55000);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (2, 1001, 102, 2, 800);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (3, 1002, 104, 2, 7500);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (4, 1002, 106, 10, 100);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (5, 1003, 108, 1, 18000);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (6, 1004, 103, 2, 1500);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (7, 1004, 107, 5, 200);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (8, 1005, 105, 1, 12000);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (9, 1006, 106, 20, 100);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (10, 1006, 107, 3, 200);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (11, 1007, 101, 1, 55000);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (12, 1007, 108, 2, 18000);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (13, 1008, 104, 1, 7500);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (14, 1009, 102, 5, 800);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (15, 1009, 103, 1, 1500);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (16, 1010, 105, 2, 12000);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (17, 1010, 106, 15, 100);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (18, 1011, 108, 1, 18000);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (19, 1011, 102, 3, 800);
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, UnitPrice) VALUES (20, 1012, 104, 1, 7500);

-- 1.Display all products whose price is between ₹1,000 and ₹20,000.

select * from Products
where price between 1000 and 20000;

-- 2 Find the number of orders placed in September 2025.
select *
from orders
where month(OrderDate) = 9
and year(OrderDate) = 2025;

-- 3.Display the total number of orders for each order status.

select status, count(*) as status_order
from orders
group by status;

-- 4. Find the average product price for each category.

select * from products;
select category, avg(Price) as avg_price
from products
group by category;

-- 5. Find customers who live in Chennai or Dubai.
select * from customers;

select *
from customers
where city IN ('chennai' , 'Dubai');

-- 6.Display the top 5 most expensive products.
select * from products
order by price desc
limit 5;

-- 7 Display each order ID, customer name, city, order date, and order status.
select * from orders;
select * from customers;

select orders.OrderID,
	   orders.OrderDate,
       orders.Status,
       customers.CustomerName,
	   customers.City
from orders inner join customers
ON customers.CustomerID = orders.CustomerID

-- 8. Calculate the total revenue generated by each product.

SELECT * from products;

SELECT Products.ProductID,Products.ProductName,
sum(orderdetails.Quantity * Products.Price) as total_rev
from products join orderdetails
ON products.productID = orderdetails.ProductID
group by Products.ProductID,Products.ProductName
order by total_rev desc;

-- 9. Find the total quantity sold for each product category.

select Products.Category,
sum(orderdetails.Quantity) as quantity_sold
from Products join orderdetails
ON Products.ProductID = orderdetails.ProductID
group by Products.Category
order by quantity_sold desc;

--  10.Display customers who have placed at least two orders.

select customers.CustomerID,customers.CustomerName,
count(orders.OrderID) as total_orders
from orders join customers
ON orders.CustomerID = customers.CustomerID
group by customers.CustomerID,customers.CustomerName
having count(orders.OrderID) >= 2
order by  total_orders desc; 

--11 Find the total completed sales revenue for each customer.



SELECT
    c.customer_id,
    c.customer_name,
    SUM(od.quantity * p.price) AS total_sales_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN OrderDetails od
    ON o.order_id = od.order_id
JOIN Products p
    ON od.product_id = p.product_id
WHERE o.status = 'Completed'
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_sales_revenue DESC;

-- 12.Display all products that have never been ordered.

SELECT
    p.product_id,
    p.product_name
FROM Products p
LEFT JOIN OrderDetails od
    ON p.product_id = od.product_id
WHERE od.product_id IS NULL;




       



