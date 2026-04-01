1.Project Title -- ======================================================
-- PROJECT: E-COMMERCE SALES ANALYSIS USING SQL
-- AUTHOR: Your Name
-- DESCRIPTION: Analyze sales, customers, and products
-- ======================================================
== == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == = 1.Database creation == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == = -- Create database
CREATE DATABASE ecommerce_db;

USE ecommerce_db;

== == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == = 2.Table creation == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == = -- Customers table
CREATE TABLE customers(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

--Products table
CREATE TABLE products(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(40),
    price INT
);

--Orders table
CREATE TABLE orders(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
);

--Order_items table
CREATE TABLE order_items(
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity int
);

== == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == = 3.Insert data == == == == == == == == == == == == == == == == == == == == == --Insert customers data
INSERT INTO
    customers
VALUES
    (1, 'Rahul', 'Hyderabad', '2023-01-10'),
    (2, 'Anita', 'Bangalore', '2023-02-05'),
    (3, 'Vikram', 'Chennai', '2023-03-12'),
    (4, 'Priya', 'Delhi', '2023-04-20'),
    (5, 'Arjun', 'Mumbai', '2023-05-18');

--Insert products data
INSERT INTO
    products
VALUES
    (101, 'Laptop', 'Electronics', 60000),
    (102, 'Smartphone', 'Electronics', 30000),
    (103, 'Headphones', 'Electronics', 2000),
    (104, 'Shoes', 'Fashion', 2500),
    (105, 'Watch', 'Fashion', 5000);

--Insert orders data
INSERT INTO
    orders
VALUES
    (201, 1, '2023-06-01'),
    (202, 2, '2023-06-03'),
    (203, 3, '2023-06-05'),
    (204, 1, '2023-06-07'),
    (205, 4, '2023-06-10');

--Insert Order Items data
INSERT INTO
    order_items
VALUES
    (1, 201, 101, 1),
    (2, 201, 103, 2),
    (3, 202, 102, 1),
    (4, 203, 104, 1),
    (5, 204, 105, 1),
    (6, 205, 103, 3);

== == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == 4.Analysis Queries == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == == = --=============================================
-- SECTION 1: BASIC DATA EXPLORATION
-- These queries help explore the dataset
-- ==========================================
-- Show all customers
SELECT
    *
FROM
    customers;

-- Show product name and price
SELECT
    product_name,
    price
FROM
    products;

-- Show order id and order date
SELECT
    order_id,
    order_date
FROM
    orders;

-- Show all order items
SELECT
    *
FROM
    order_items;

-- ==========================================
-- SECTION 2: DATA FILTERING
-- These queries filter data based on conditions
-- =========================================
-- Show products from Electronics category
SELECT
    product_name
FROM
    products
WHERE
    category = 'Electronics';

-- Show customers from Hyderabad
SELECT
    customer_name
FROM
    customers
WHERE
    city = 'Hyderabad';

-- ==========================================
-- SECTION 3: JOIN OPERATIONS
-- Combining data from multiple tables
-- ==========================================
-- Orders with customer names
SELECT
    order_id,
    order_date,
    customer_name
FROM
    orders
    JOIN customers ON orders.customer_id = customers.customer_id;

-- Products purchased in each order
SELECT
    order_id,
    product_name,
    quantity
FROM
    order_items
    JOIN products ON order_items.product_id = products.product_id;

-- ==========================================
-- SECTION 4: AGGREGATION ANALYSIS
-- Using GROUP BY with aggregate functions
-- ==========================================
-- Total quantity sold per product
SELECT
    product_name,
    SUM(quantity) AS total_quantity
FROM
    products
    JOIN order_items ON products.product_id = order_items.product_id
GROUP BY
    product_name;

-- Number of orders per customer
SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM
    orders
GROUP BY
    customer_id;

-- Total items per order
SELECT
    order_id,
    SUM(quantity) AS total_items
FROM
    order_items
GROUP BY
    order_id;

-- ==========================================
-- SECTION 5: SALES AND REVENUE ANALYSIS
-- Business analysis queries
-- ==========================================
-- Revenue generated by each product
SELECT
    product_name,
    SUM(price * quantity) AS total_revenue
FROM
    products
    JOIN order_items ON products.product_id = order_items.product_id
GROUP BY
    product_name;

-- Revenue generated by each category
SELECT
    category,
    SUM(price * quantity) AS total_revenue
FROM
    products
    JOIN order_items ON products.product_id = order_items.product_id
GROUP BY
    category;

-- Total spending by each customer
SELECT
    customer_name,
    SUM(price * quantity) AS total_spent
FROM
    customers
    JOIN orders ON customers.customer_id = orders.customer_id
    JOIN order_items ON orders.order_id = order_items.order_id
    JOIN products ON order_items.product_id = products.product_id
GROUP BY
    customer_name;

-- ==========================================
-- SECTION 6: RANKING AND SORTING
-- Identify highest and lowest values
-- ==========================================
-- Most expensive product
SELECT
    product_name,
    price
FROM
    products
ORDER BY
    price DESC
LIMIT
    1;

-- Cheapest product
SELECT
    product_name,
    price
FROM
    products
ORDER BY
    price ASC
LIMIT
    1;

-- ==========================================
-- SECTION 7: SUMMARY STATISTICS
-- Overall dataset metrics
-- ==========================================
-- Total number of customers
SELECT
    COUNT(customer_id) AS total_customers
FROM
    customers;

-- Average product price
SELECT
    AVG(price) AS average_price
FROM
    products;

-- ==========================================
-- SECTION 8: ADVANCED SQL - WINDOW FUNCTIONS
-- Ranking and analytical calculations
-- ==========================================
-- Rank products by price
SELECT
    product_name,
    price,
    RANK() OVER(
        ORDER BY
            price DESC
    ) AS price_rank
FROM
    products;

-- Row number for orders
SELECT
    order_id,
    customer_id,
    ROW_NUMBER() OVER(
        ORDER BY
            order_id
    ) AS row_num
FROM
    orders;

-- Running total revenue by order
SELECT
    order_id,
    SUM(price * quantity) AS order_revenue,
    SUM(SUM(price * quantity)) OVER(
        ORDER BY
            order_id
    ) AS running_total
FROM
    order_items
    JOIN products ON order_items.product_id = products.product_id
GROUP BY
    order_id;
    

    ===end of the project===

