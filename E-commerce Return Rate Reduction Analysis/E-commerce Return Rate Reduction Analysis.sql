CREATE TABLE ecommerce_data (
    product_category_name VARCHAR(100),
    price FLOAT,
    freight_value FLOAT,
    delivery_days INT,
    customer_state VARCHAR(10),
    returned INT
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ecommerce_data.csv'
INTO TABLE ecommerce_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

Select * from ecommerce_data;

/* 1)overall Return rate */
SELECT
    COUNT(*) AS total_orders,
    SUM(returned) AS total_returns,
    ROUND(SUM(returned) * 100.0 / COUNT(*), 2) AS return_rate_percent
FROM ecommerce_data;

/* 2)Return Rate by Product Category */
SELECT
    product_category_name,
    COUNT(*) AS total_orders,
    SUM(returned) AS total_returns,
    ROUND(SUM(returned) * 100.0 / COUNT(*), 2) AS return_rate_percent
FROM ecommerce_data
GROUP BY product_category_name
HAVING COUNT(*) > 100
ORDER BY return_rate_percent DESC;

/* 3)Return Rate by Geography (State) */
SELECT
    customer_state,
    COUNT(*) AS total_orders,
    SUM(returned) AS total_returns,
    ROUND(SUM(returned) * 100.0 / COUNT(*), 2) AS return_rate_percent
FROM ecommerce_data
GROUP BY customer_state
ORDER BY return_rate_percent DESC;

/* 4)Price Range vs Returns */
SELECT
    CASE
        WHEN price < 50 THEN 'Low Price'
        WHEN price BETWEEN 50 AND 200 THEN 'Mid Price'
        ELSE 'High Price'
    END AS price_range,
    COUNT(*) AS total_orders,
    ROUND(SUM(returned) * 100.0 / COUNT(*), 2) AS return_rate_percent
FROM ecommerce_data
GROUP BY price_range
ORDER BY return_rate_percent DESC;

/* 5)Delivery Speed vs Returns */
SELECT
    CASE
        WHEN delivery_days <= 5 THEN 'Fast Delivery'
        WHEN delivery_days BETWEEN 6 AND 10 THEN 'Medium Delivery'
        ELSE 'Slow Delivery'
    END AS delivery_speed,
    COUNT(*) AS total_orders,
    ROUND(SUM(returned) * 100.0 / COUNT(*), 2) AS return_rate_percent
FROM ecommerce_data
GROUP BY delivery_speed
ORDER BY return_rate_percent DESC;

/* 6)Identify High-Risk Orders */
SELECT
    product_category_name,
    customer_state,
    price,
    delivery_days
FROM ecommerce_data
WHERE returned = 1
ORDER BY delivery_days DESC;

/* 7)Create Reusable KPI View */
CREATE VIEW category_return_kpis AS
SELECT
    product_category_name,
    COUNT(*) AS total_orders,
    SUM(returned) AS total_returns,
    ROUND(SUM(returned) * 100.0 / COUNT(*), 2) AS return_rate_percent
FROM ecommerce_data
GROUP BY product_category_name;

