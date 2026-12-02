-- 21. Find the Highest-Spending City
-- First create a CTE containing:
--     city
--     total_revenue
-- Then use the CTE to find the city with the highest revenue.
-- Return:
--     city
--     total_revenue
-- Restriction: Don't calculate the city revenue twice.

USE CTE_Practice_DB;
GO

WITH
    city_revenue AS (
        SELECT c.city, SUM(o.amount) AS total_revenue
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY
            c.city
    )
SELECT TOP 1 city, total_revenue
FROM city_revenue
ORDER BY total_revenue DESC;

-- 22. Find the Highest-Spending Customer
-- Create a CTE containing each customer's total spending.
-- Then find the customer with the highest spending.
-- Return:
--     customer_id
--     total_spending
-- You may use TOP 1 here.

USE CTE_Practice_DB;
GO

WITH
    customer_spending AS (
        SELECT c.customer_id, SUM(o.amount) AS total_spending
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY
            c.customer_id
    )
SELECT TOP 1 customer_id, total_spending
FROM customer_spending
ORDER BY total_spending DESC;

-- 23. Find Products Above Average Price
-- Create a CTE containing the average product price.
-- Then return products whose price is above the average.
-- Return:
--     product_id
--     product_name
--     price
-- Think:
-- products
-- ↓
-- CTE
-- ↓
-- average price
-- ↓
-- compare products against average

USE CTE_Practice_DB;
GO

WITH
    average_price AS (
        SELECT AVG(price) AS avg_price
        FROM products
    )
SELECT p.product_id, p.product_name, p.price
FROM products p
    CROSS JOIN average_price a_p
WHERE
    p.price > a_p.avg_price;