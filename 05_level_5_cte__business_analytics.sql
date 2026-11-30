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