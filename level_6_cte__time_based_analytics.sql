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
        DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1) AS [month],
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

-- 28. Find Months Above Average Revenue
-- Create a CTE containing monthly revenue.
-- Then calculate the average monthly revenue.
-- Return months where revenue is greater than the average monthly revenue.
-- Return:
--     month
--     monthly_revenue
-- This is another:
--     CTE
--     ↓
--     aggregate
--     ↓
--     comparison
-- pattern.

USE CTE_Practice_DB;
GO

WITH
    MonthlyRevenue AS (
        SELECT DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1) AS [month], SUM(amount) AS monthly_revenue
        FROM orders
        WHERE
            status = 'Completed'
        GROUP BY
            DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1)
    )
SELECT [month], monthly_revenue
FROM MonthlyRevenue
WHERE monthly_revenue > (
    SELECT AVG(monthly_revenue)
    FROM MonthlyRevenue
)
ORDER BY [month];