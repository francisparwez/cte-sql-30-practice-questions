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

-- 24. Find Customers Above Average Spending
-- Create a CTE containing:
--     customer_id
--     total_spending
-- Create another CTE containing the average customer spending.
-- Return customers whose spending is above the average.
-- Return:
--     customer_id
--     total_spending

USE CTE_Practice_DB;
GO

WITH
    top_spenders AS (
        SELECT c.customer_id, SUM(o.amount) AS total_spending
        FROM customers c
            JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY
            c.customer_id
    ),
    average_spendings AS (
        SELECT AVG(total_spending) AS average_spending
        FROM top_spenders
    )
SELECT t_s.customer_id, t_s.total_spending
FROM
    top_spenders t_s
    CROSS JOIN average_spendings a_s
WHERE
    t_s.total_spending > a_s.average_spending;

-- 25. Find Cities Above Average Revenue
-- Create a CTE containing revenue by city.
-- Then calculate the average city revenue.
-- Return cities whose revenue is above the average city revenue.
-- Return:
--     city
--     total_revenue
-- This is a very common analytics pattern.

USE CTE_Practice_DB;
GO

WITH
    CityRevenue AS (
        SELECT c.city, SUM(o.amount) AS total_revenue
        FROM customers c
            INNER JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY
            c.city
    )
SELECT city, total_revenue
FROM CityRevenue
WHERE
    total_revenue > (
        SELECT AVG(total_revenue)
        FROM CityRevenue
    );

-- 26. Monthly Revenue Report
-- Create a CTE that calculates completed revenue for each month.
-- Return:
--     month
--     monthly_revenue
-- You can use:
--     DATEFROMPARTS(
--         YEAR(order_date),
--         MONTH(order_date),
--         1
--     )
-- as your month.

USE CTE_Practice_DB;
GO

WITH
    MonthlyRevenueCTE AS (
        SELECT
            DATEFROMPARTS (
                YEAR(order_date),
                MONTH(order_date),
                1
            ) AS month,
            SUM(amount) AS monthly_revenue
        FROM orders
        WHERE
            status = 'Completed'
        GROUP BY
            DATEFROMPARTS (
                YEAR(order_date),
                MONTH(order_date),
                1
            )
    )
SELECT month, monthly_revenue
FROM MonthlyRevenueCTE
ORDER BY month;

-- 27. Find the Best Revenue Month
-- First create a CTE containing monthly revenue. Then find the month with the highest revenue.
-- Return:
--     month
--     monthly_revenue
-- Use TOP 1

USE CTE_Practice_DB;
GO

WITH MonthlyRevenue AS (
    SELECT 
        FORMAT(order_date, 'yyyy-MM') AS [month],
        SUM(amount) AS monthly_revenue
    FROM orders
    WHERE status = 'Completed' -- Remove this line if you want to include Pending/Cancelled orders
    GROUP BY FORMAT(order_date, 'yyyy-MM')
)
SELECT TOP 1
    [month],
    monthly_revenue
FROM MonthlyRevenue
ORDER BY monthly_revenue DESC, [month] DESC;