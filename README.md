# 🟢 30 Beginner CTE Practice Questions --- SQL Server

A beginner-friendly **T-SQL Common Table Expression (CTE) practice project** built around a small e-commerce dataset.

The goal is to learn how to use CTEs to break analytical problems into clear, reusable steps --- starting with simple filtering and progressing to aggregation, joins, multiple CTEs, comparisons, time-based analysis, and business-focused analytical pipelines.

---

## 📌 Project Overview

This project is designed for practicing **CTEs in Microsoft SQL Server**.

The practice progression is:

```text
Basic CTEs
   ↓
CTE + Aggregation
   ↓
CTE + JOIN
   ↓
Multiple CTEs
   ↓
Business Analytics
   ↓
Time-Based Analytics
   ↓
Beginner Boss Challenges
```

The 30 questions are intentionally kept at beginner level while gradually increasing the amount of analytical thinking required.

### 📈 Current Progress

**Beginner CTE Progress: 27 / 30 questions completed** 🎯

- ✅ Question 1 — Find High-Value Orders
- ✅ Question 2 — Find Completed Orders
- ✅ Question 3 — Find Customers From Karachi
- ✅ Question 4 — Find Expensive Products
- ✅ Question 5 — Find Recent Customers
- ✅ Question 6 — Calculate Total Revenue
- ✅ Question 7 — Calculate Revenue by Customer
- ✅ Question 8 — Find Customers Spending More Than 100,000
- ✅ Question 9 — Calculate Average Order Amount
- ✅ Question 10 — Find Customers With More Than 3 Orders
- ✅ Question 11 — Customer Spending Report
- ✅ Question 12 — High-Value Customer Report
- ✅ Question 13 — Customer Order Count Report
- ✅ Question 14 — Customers With Completed Orders
- ✅ Question 15 — City Revenue Report
- ✅ Question 16 — High-Value Customer Identification
- ✅ Question 17 — Compare Each Order With Customer's Previous Order
- ✅ Question 18 — Large Orders vs Average Order
- ✅ Question 19 — High-Spending Customers With Their Order Count
- ✅ Question 20 — Customer Performance Summary
- ✅ Question 21 — Find the Highest-Spending City
- ✅ Question 22 — Find the Highest-Spending Customer
- ✅ Question 23 — Find Products Above Average Price
- ✅ Question 24 — Find Customers Above Average Spending
- ✅ Question 25 — Find Cities Above Average Revenue
- ✅ Question 26 — Monthly Revenue Report
- ⚠️ Question 27 — Find the Best Revenue Month (SQL grouping mismatch to fix)
- ✅ Question 28 — Find Months Above Average Revenue
- ⬜ Questions 29–30 — Not yet completed

---

## 🗄️ SQL Environment

**Database:** `CTE_Practice_DB`\
**SQL Dialect:** T-SQL / Microsoft SQL Server

The database is created in the SQL schema file:

```sql
CREATE DATABASE CTE_Practice_DB;
GO

USE CTE_Practice_DB;
GO
```

---

# 🧱 Database Schema

The project contains **4 related tables**:

```text
customers
    │
    │ 1-to-many
    ▼
  orders
    │
    │ 1-to-many
    ▼
order_items
    ▲
    │ many-to-1
    │
products
```

### 1. `customers`

Stores customer information.

Column Data Type Description

---

`customer_id` INT Primary key
`customer_name` VARCHAR(100) Customer name
`city` VARCHAR(50) Customer city
`signup_date` DATE Customer signup date

**Records:** 25 customers

---

### 2. `orders`

Stores customer orders.

Column Data Type Description

---

`order_id` INT Primary key
`customer_id` INT Foreign key to `customers`
`order_date` DATE Date of order
`amount` DECIMAL(12,2) Order amount
`status` VARCHAR(20) Order status

**Records:** 40 orders

The dataset contains these order statuses:

- `Completed`
- `Pending`
- `Cancelled`

---

### 3. `products`

Stores products available for purchase.

Column Data Type Description

---

`product_id` INT Primary key
`product_name` VARCHAR(100) Product name
`category` VARCHAR(50) Product category
`price` DECIMAL(10,2) Product price

**Records:** 25 products

Example categories include:

- Laptops
- Smartphones
- Tablets
- Accessories
- Monitors
- Wearables
- Storage

---

### 4. `order_items`

Stores products included in each order.

Column Data Type Description

---

`order_id` INT Foreign key to `orders`
`product_id` INT Foreign key to `products`
`quantity` INT Quantity purchased

The table uses a composite primary key:

```sql
PRIMARY KEY (order_id, product_id)
```

---

# 📊 Dataset Summary

Table Purpose Records

---

`customers` Customer information 25
`products` Product catalog 25
`orders` Customer orders 40
`order_items` Products within orders 55

The data covers customer signups from **January 2024 to March 2025** and orders from **January 2025 to May 2025**.

---

# 🎯 Practice Questions

## 🟢 Level 1 --- Understanding a Basic CTE

### 1. Find High-Value Orders

The sales team wants a list of orders worth more than `50,000`.

Create a CTE containing only orders where:

```text
amount > 50000
```

Return:

- `order_id`
- `customer_id`
- `order_date`
- `amount`

**Goal:** Learn the basic `WITH cte_name AS (...)` structure.

### ✅ Solution — Question 1

```sql
WITH high_value_orders AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        amount
    FROM orders
    WHERE amount > 50000
)
SELECT *
FROM high_value_orders;
```

**Concepts practiced:**

- Basic CTE structure
- `WITH ... AS (...)`
- Filtering with `WHERE`
- Selecting data from a CTE
- Descriptive CTE naming

---

### 2. Find Completed Orders

The finance team only wants to analyze completed orders.

Create a CTE containing only:

```text
status = 'Completed'
```

Return:

- `order_id`
- `customer_id`
- `amount`
- `status`

### ✅ Solution — Question 2

```sql
WITH completed_orders AS (
    SELECT
        order_id,
        customer_id,
        amount,
        status
    FROM orders
    WHERE status = 'Completed'
)
SELECT *
FROM completed_orders;
```

**Concepts practiced:**

- Basic CTE structure
- Filtering rows inside a CTE
- Querying the CTE in the final `SELECT`
- Descriptive CTE naming

---

### 3. Find Customers From Karachi

The marketing team wants to analyze Karachi customers separately.

Create a CTE containing only customers whose city is:

```text
Karachi
```

Return:

- `customer_id`
- `customer_name`
- `city`
- `signup_date`

### ✅ Solution — Question 3

```sql
WITH customers_in_karachi AS (
    SELECT
        customer_id,
        customer_name,
        city,
        signup_date
    FROM customers
    WHERE city = 'Karachi'
)
SELECT *
FROM customers_in_karachi;
```

**Concepts practiced:**

- Filtering text values with `WHERE`
- Selecting specific columns inside a CTE
- Using a descriptive CTE name for a filtered customer dataset

---

### 4. Find Expensive Products

The product team considers products above `10,000` to be premium products.

Create a CTE containing premium products.

Return:

- `product_id`
- `product_name`
- `category`
- `price`

### ✅ Solution — Question 4

```sql
WITH premium_products AS (
    SELECT
        product_id,
        product_name,
        category,
        price
    FROM products
    WHERE price >= 10000
)
SELECT *
FROM premium_products;
```

**Concepts practiced:**

- Filtering numeric values with `WHERE`
- Using a CTE to create a named subset of the product catalog

**Threshold note:** The implemented condition `price >= 10000` includes products priced exactly at `10,000`. To interpret “above `10,000`” strictly, use `price > 10000` in the SQL file.

---

### 5. Find Recent Customers

The company wants to identify customers who signed up after:

```text
2025-01-01
```

Create a CTE for these customers.

Return:

- `customer_id`
- `customer_name`
- `signup_date`

### ✅ Solution — Question 5

```sql
WITH recent_customers AS (
    SELECT
        customer_id,
        customer_name,
        signup_date
    FROM customers
    WHERE signup_date > '2025-01-01'
)
SELECT *
FROM recent_customers;
```

**Concepts practiced:**

- Filtering date values with `WHERE`
- Applying a strict date comparison with `>`
- Naming and querying a CTE for recent signups

---

# 🟢 Level 2 --- CTE + Aggregation

Now use CTEs to perform an aggregation first and then query the resulting dataset.

---

### 6. Calculate Total Revenue

Create a CTE that calculates the company's total revenue from completed orders.

Return:

- `total_revenue`

Think:

```text
orders
   ↓
filter completed
   ↓
SUM(amount)
   ↓
CTE
```

### ✅ Solution — Question 6

```sql
WITH completed_orders AS (
    SELECT
        amount,
        status
    FROM orders
    WHERE status = 'Completed'
)
SELECT SUM(amount) AS total_revenue
FROM completed_orders;
```

**Concepts practiced:**

- Filtering completed orders inside a CTE
- Using `SUM()` to calculate company-wide revenue
- Returning a single aggregate result without `GROUP BY`
- Assigning an alias with `AS total_revenue`

---

### 7. Calculate Revenue by Customer

Create a CTE that calculates how much each customer has spent.

Only include completed orders.

Return:

- `customer_id`
- `total_spending`

### ✅ Solution — Question 7

```sql
WITH completed_customer_order AS (
    SELECT
        c.customer_id,
        o.amount
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.status = 'Completed'
)
SELECT
    customer_id,
    SUM(amount) AS total_spending
FROM completed_customer_order
GROUP BY customer_id;
```

**Concepts practiced:**

- Joining customers to their orders
- Filtering completed orders inside a CTE
- Using `SUM()` to calculate spending per customer
- Grouping by `customer_id` to return one total per customer

---

### 8. Find Customers Spending More Than 100,000

First create a CTE containing each customer's total spending.

Then use the CTE to find customers whose spending is greater than:

```text
100000
```

Return:

- `customer_id`
- `total_spending`

**Important:** Do not calculate the `SUM()` again in the outer query.

### ✅ Solution — Question 8

```sql
WITH customers_total_spending AS (
    SELECT
        c.customer_id,
        SUM(o.amount) AS total_spending
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.status = 'Completed'
    GROUP BY c.customer_id
)
SELECT *
FROM customers_total_spending
WHERE total_spending > 100000;
```

**Concepts practiced:**

- Joining customers to their orders
- Filtering completed orders before aggregation
- Calculating customer-level totals with `SUM()`
- Grouping by `customer_id`
- Filtering an aggregated result in the outer query
- Reusing the CTE's `total_spending` column without recalculating `SUM()`

---

### 9. Calculate Average Order Amount

Create a CTE containing completed orders.

Then calculate the average order amount from that CTE.

Return:

- `average_order_amount`

### ✅ Solution — Question 9

```sql
WITH completed_orders AS (
    SELECT amount
    FROM orders
    WHERE status = 'Completed'
)
SELECT
    CAST(AVG(amount) AS DECIMAL(10, 2)) AS average_order_amount
FROM completed_orders;
```

**Concepts practiced:**

- Filtering completed orders inside a CTE
- Using `AVG()` to calculate the average order amount
- Casting the aggregate result to `DECIMAL(10, 2)`
- Using the CTE as the input to the outer query

---

### 10. Find Customers With More Than 3 Orders

Create a CTE that counts orders for each customer.

Then return customers who have made more than:

```text
3 orders
```

Return:

- `customer_id`
- `order_count`

### ✅ Solution — Question 10

```sql
WITH customer_order_counts AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
)
SELECT
    customer_id,
    total_orders
FROM customer_order_counts
WHERE total_orders > 3;
```

**Concepts practiced:**

- Counting orders with `COUNT()`
- Grouping orders by `customer_id`
- Creating a customer-level order count in a CTE
- Filtering the aggregated results in the outer query
- Reusing the CTE's order-count column without recalculating `COUNT()`

**Output naming note:** The question requests `order_count`, but the implemented SQL uses `total_orders` as the column alias. Rename the alias in the SQL file if you want the output column to match the requested name exactly.

---

# 🟢 Level 3 --- CTE + JOIN

Now bring multiple tables into CTE-based analysis.

---

### 11. Customer Spending Report

Create a CTE that calculates total spending for each customer.

Then join the CTE with `customers`.

Return:

- `customer_id`
- `customer_name`
- `city`
- `total_spending`

Pattern:

```text
orders
   ↓
CTE: calculate spending
   ↓
JOIN customers
   ↓
customer report
```

### ✅ Solution — Question 11

```sql
WITH customers_spending AS (
    SELECT
        c.customer_id,
        SUM(o.amount) AS total_spending
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.status = 'Completed'
    GROUP BY c.customer_id
)
SELECT
    cs.customer_id,
    c.customer_name,
    c.city,
    total_spending
FROM customers_spending AS cs
JOIN customers AS c
    ON cs.customer_id = c.customer_id;
```

**Concepts practiced:**

- Joining customers to their orders inside a CTE
- Filtering completed orders before aggregation
- Calculating customer-level spending with `SUM()`
- Grouping by `customer_id` to produce one spending total per customer
- Joining the aggregated CTE back to `customers`
- Separating metric calculation from the final customer report

---

### 12. High-Value Customer Report

Create a CTE containing customers whose total spending exceeds:

```text
100000
```

Then join it with the `customers` table.

Return:

- `customer_id`
- `customer_name`
- `city`
- `total_spending`

### ✅ Solution — Question 12

```sql
WITH high_valued_customer AS (
    SELECT
        c.customer_id,
        SUM(o.amount) AS total_spending
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.status = 'Completed'
    GROUP BY c.customer_id
    HAVING SUM(o.amount) > 100000
)
SELECT
    h_v_c.customer_id,
    c.customer_name,
    c.city,
    h_v_c.total_spending
FROM high_valued_customer AS h_v_c
JOIN customers AS c
    ON h_v_c.customer_id = c.customer_id;
```

**Concepts practiced:**

- Joining customers to their orders inside a CTE
- Filtering completed orders before aggregation
- Calculating customer-level spending with `SUM()`
- Grouping by `customer_id` to produce one spending total per customer
- Filtering aggregated customer totals with `HAVING`
- Joining the qualifying CTE results back to `customers`
- Separating customer metric calculation from the final report

---

### 13. Customer Order Count Report

Create a CTE that calculates the number of orders for each customer.

Join it with `customers`.

Return:

- `customer_id`
- `customer_name`
- `order_count`

### ✅ Solution — Question 13

```sql
WITH customer_order_count AS (
    SELECT
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
)
SELECT
    c_o_c.customer_id,
    c.customer_name,
    c_o_c.order_count
FROM customer_order_count AS c_o_c
JOIN customers AS c
    ON c_o_c.customer_id = c.customer_id;
```

**Concepts practiced:**

- Counting orders with `COUNT()`
- Grouping orders by `customer_id`
- Creating a customer-level order count in a CTE
- Joining the aggregated CTE with `customers`
- Retrieving customer names in the outer query
- Counting all orders without filtering by status

---

### 14. Customers With Completed Orders

Create a CTE containing customers who have completed orders.

Then join that result to `customers`.

Only customers with at least one completed order should appear.

Return:

- `customer_id`
- `customer_name`
- `city`

---

### ✅ Solution — Question 14

```sql
WITH completed_orders AS (
    SELECT DISTINCT
        customer_id
    FROM orders
    WHERE status = 'Completed'
)
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers AS c
JOIN completed_orders AS co
    ON c.customer_id = co.customer_id;
```

**Concepts practiced:**

- Creating a CTE containing customer IDs from completed orders
- Filtering orders by status with `WHERE`
- Using `DISTINCT` to return each qualifying customer only once
- Joining the CTE with `customers` using `INNER JOIN`
- Returning only the requested customer details
- Excluding customers without at least one completed order

---

### 15. City Revenue Report

Create a CTE that calculates total completed-order revenue for each city.

You will need to join:

```text
customers
   +
orders
```

inside the CTE.

Return:

- `city`
- `total_revenue`

---

### ✅ Solution — Question 15

```sql
WITH completed_order AS (
    SELECT
        c.city,
        o.amount
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    WHERE o.status = 'Completed'
)
SELECT
    city,
    SUM(amount) AS total_revenue
FROM completed_order
GROUP BY city;
```

**Concepts practiced:**

- Joining `customers` and `orders` using `customer_id`
- Filtering completed orders inside a CTE
- Selecting city and order amount for the intermediate dataset
- Using `SUM()` to calculate total revenue
- Grouping by `city` to produce one revenue total per city
- Separating row-level preparation from city-level aggregation

---

# 🟢 Level 4 --- Multiple CTEs

Now start using more than one CTE.

---

### 16. High-Value Customer Identification

Create two CTEs:

**CTE 1**

Calculate total spending for every customer.

**CTE 2**

Filter those customers to only customers spending more than:

```text
100000
```

Then join the result with `customers`.

Return:

- `customer_id`
- `customer_name`
- `city`
- `total_spending`

Think:

```text
orders
   ↓
CTE 1: customer spending
   ↓
CTE 2: high-value customers
   ↓
customers
   ↓
final report
```

### ✅ Solution — Question 16

```sql
WITH customers_spending AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
),
high_value_customers AS (
    SELECT *
    FROM customers_spending
    WHERE total_spending > 100000
)
SELECT
    hvc.customer_id,
    c.customer_name,
    c.city,
    hvc.total_spending
FROM high_value_customers AS hvc
JOIN customers AS c
    ON hvc.customer_id = c.customer_id;
```

**Concepts practiced:**

- Creating multiple CTEs in a single `WITH` clause
- Calculating total spending per customer with `SUM()`
- Grouping orders by `customer_id`
- Referencing the first CTE from a second CTE
- Filtering aggregated customer spending with `WHERE`
- Joining the high-value customer CTE with `customers`
- Returning customer details alongside the calculated spending metric
- Including all order statuses because the question does not specify a status filter

---

### 17. Compare Each Order With Customer's Previous Order

Compare each order with the customer's immediately previous order.

Create:

**CTE 1 — Customer Orders**

Use `LAG()` to retrieve the previous order amount for each customer.

- Partition by `customer_id`
- Order by `order_date` and `order_id`

**CTE 2 — Order Comparison**

Calculate the percentage change between the current order amount and the previous order amount.

Use:

```text
(Current Amount - Previous Amount) / Previous Amount × 100
```

Return:

- `customer_id`
- `order_id`
- `order_date`
- `amount`
- `previous_amount`
- `percentage_change`

The first order for each customer has no previous amount, so its percentage change is `NULL`. A previous amount of zero is also handled safely to avoid division by zero.

### ✅ Solution — Question 17

```sql
WITH customer_orders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        LAG(amount) OVER (
            PARTITION BY customer_id
            ORDER BY order_date, order_id
        ) AS previous_amount
    FROM orders
),
order_comparison AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        previous_amount,
        (
            (amount - previous_amount) * 100.0
            / NULLIF(previous_amount, 0)
        ) AS percentage_change
    FROM customer_orders
)
SELECT
    customer_id,
    order_id,
    order_date,
    amount,
    previous_amount,
    percentage_change
FROM order_comparison
ORDER BY customer_id, order_date, order_id;
```

**Concepts practiced:**

- Creating multiple CTEs in a single `WITH` clause
- Using `LAG()` to retrieve the previous order amount
- Using `PARTITION BY` to perform the comparison separately for each customer
- Ordering window-function rows by `order_date` and `order_id`
- Calculating percentage change between consecutive orders
- Using `100.0` to support decimal arithmetic
- Using `NULLIF()` to prevent division-by-zero errors
- Handling the first order for each customer, where no previous amount exists
- Separating previous-order retrieval from the percentage calculation

---

### 18. Large Orders vs Average Order

Create:

**CTE 1**

Get completed orders.

**CTE 2**

Calculate the average order amount from the completed orders in CTE 1.

Then return orders whose amount is greater than the average completed-order amount.

Return:

- `order_id`
- `customer_id`
- `amount`

### ✅ Solution — Question 18

```sql
WITH completed_order AS (
    SELECT
        order_id,
        customer_id,
        amount
    FROM orders
    WHERE status = 'Completed'
),
average_order AS (
    SELECT
        AVG(CAST(amount AS DECIMAL(18, 2))) AS avg_amount
    FROM completed_order
)
SELECT
    c.order_id,
    c.customer_id,
    c.amount
FROM completed_order AS c
CROSS JOIN average_order AS a
WHERE c.amount > a.avg_amount;
```

**Concepts practiced:**

- Creating multiple CTEs in a single `WITH` clause
- Filtering completed orders inside the first CTE
- Using `AVG()` to calculate the average completed-order amount
- Using `CAST()` to specify decimal precision for the average calculation
- Using `CROSS JOIN` to make the single average value available to each completed order
- Filtering orders whose amount is greater than the average
- Separating dataset preparation, aggregate calculation, and final filtering

---

### 19. High-Spending Customers With Their Order Count

Create:

**CTE 1**

Calculate customer spending.

**CTE 2**

Calculate customer order count.

Then join the two CTEs.

Finally return customers who spent more than:

```text
100000
```

Return:

- `customer_id`
- `total_spending`
- `order_count`

---

### ✅ Solution — Question 19

```sql
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
),
customer_order_count AS (
    SELECT
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
)
SELECT
    cs.customer_id,
    cs.total_spending,
    coc.order_count
FROM customer_spending AS cs
JOIN customer_order_count AS coc
    ON cs.customer_id = coc.customer_id
WHERE cs.total_spending > 100000;
```

**Concepts practiced:**

- Creating multiple CTEs in a single `WITH` clause
- Calculating total spending per customer with `SUM()`
- Counting orders per customer with `COUNT()`
- Grouping each CTE by `customer_id`
- Joining the two aggregated CTEs using `INNER JOIN`
- Filtering customers whose total spending exceeds `100,000`
- Returning customer-level spending and order-count metrics
- Including all order statuses because the question does not specify a status filter

---

### 20. Customer Performance Summary

Create multiple CTEs:

- CTE 1: Customer total spending
- CTE 2: Customer order count

Then join them with `customers`.

Return:

- `customer_id`
- `customer_name`
- `city`
- `total_spending`
- `order_count`

This should resemble a small analytical dataset that could be given to a
business analyst.

### ✅ Solution — Question 20

```sql
WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
),
customer_order_count AS (
    SELECT
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
)
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    COALESCE(cs.total_spending, 0) AS total_spending,
    COALESCE(coc.order_count, 0) AS order_count,
    ROUND(
        COALESCE(
            cs.total_spending / NULLIF(coc.order_count, 0),
            0
        ),
        2
    ) AS avg_order_value
FROM customers AS c
LEFT JOIN customer_spending AS cs
    ON c.customer_id = cs.customer_id
LEFT JOIN customer_order_count AS coc
    ON c.customer_id = coc.customer_id;
```

**Concepts practiced:**

- Creating multiple CTEs in a single `WITH` clause
- Calculating customer-level spending with `SUM()`
- Counting customer orders with `COUNT()`
- Grouping both CTEs by `customer_id`
- Joining the aggregated CTEs to `customers` using `LEFT JOIN`
- Retaining customers with no orders in the final report
- Using `COALESCE()` to display zero for missing spending and order counts
- Using `NULLIF()` to prevent division by zero
- Using `ROUND()` to display the additional average order value to two decimal places
- Including all order statuses because the question does not specify a status filter

**Additional metric:** The implementation also returns `avg_order_value`, calculated as total spending divided by order count. This column is an extension beyond the five requested output columns.

---

# 🟢 Level 5 --- CTE + Business Analytics

The questions are still beginner level, but now focus more on realistic
business problems.

---

### 21. Find the Highest-Spending City

First create a CTE containing:

- `city`
- `total_revenue`

Then use the CTE to find the city with the highest revenue.

Return:

- `city`
- `total_revenue`

**Restriction:** Do not calculate city revenue twice.

### ✅ Solution — Question 21

```sql
WITH city_revenue AS (
    SELECT
        c.city,
        SUM(o.amount) AS total_revenue
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.city
)
SELECT TOP 1
    city,
    total_revenue
FROM city_revenue
ORDER BY total_revenue DESC;
```

**Concepts practiced:**

- Creating a CTE to calculate revenue by city
- Joining `customers` and `orders` using `customer_id`
- Using `SUM()` to calculate total revenue for each city
- Grouping orders by `city`
- Reusing the CTE's `total_revenue` column in the outer query without recalculating revenue
- Using `ORDER BY ... DESC` to rank cities by revenue
- Using `TOP 1` to return the city with the highest revenue
- Including all order statuses because the question does not specify a status filter

---

### 22. Find the Highest-Spending Customer

Create a CTE containing each customer's total spending.

Then find the customer with the highest spending.

Return:

- `customer_id`
- `total_spending`

You may use `TOP 1`.

### ✅ Solution — Question 22

```sql
WITH customer_spending AS (
    SELECT
        c.customer_id,
        SUM(o.amount) AS total_spending
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
)
SELECT TOP 1
    customer_id,
    total_spending
FROM customer_spending
ORDER BY total_spending DESC;
```

**Concepts practiced:**

- Creating a CTE to calculate total spending per customer
- Joining `customers` and `orders` using `customer_id`
- Using `SUM()` to calculate each customer's total spending
- Grouping orders by `customer_id`
- Reusing the CTE's `total_spending` column in the outer query
- Using `ORDER BY ... DESC` to rank customers by spending
- Using `TOP 1` to return the highest-spending customer
- Including all order statuses because the question does not specify a status filter

---

### 23. Find Products Above Average Price

Create a CTE containing the average product price.

Then return products whose price is above the average.

Return:

- `product_id`
- `product_name`
- `price`

Think:

```text
products
   ↓
CTE
   ↓
average price
   ↓
compare products against average
```

### ✅ Solution — Question 23

```sql
WITH average_price AS (
    SELECT
        AVG(price) AS avg_price
    FROM products
)
SELECT
    p.product_id,
    p.product_name,
    p.price
FROM products AS p
CROSS JOIN average_price AS a_p
WHERE p.price > a_p.avg_price;
```

**Concepts practiced:**

- Creating a CTE to calculate the average product price
- Using `AVG()` to calculate the average across all products
- Using `CROSS JOIN` to make the single average value available to every product
- Comparing each product's price against the average price
- Using `WHERE` with `>` to return only products priced strictly above the average
- Separating aggregate calculation from the final product filtering

---

### 24. Find Customers Above Average Spending

Create a CTE containing:

- `customer_id`
- `total_spending`

Create another CTE containing the average customer spending.

Return customers whose spending is above the average.

Return:

- `customer_id`
- `total_spending`

### ✅ Solution — Question 24

```sql
WITH top_spenders AS (
    SELECT
        c.customer_id,
        SUM(o.amount) AS total_spending
    FROM customers AS c
    JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id
),
average_spendings AS (
    SELECT
        AVG(total_spending) AS average_spending
    FROM top_spenders
)
SELECT
    t_s.customer_id,
    t_s.total_spending
FROM top_spenders AS t_s
CROSS JOIN average_spendings AS a_s
WHERE t_s.total_spending > a_s.average_spending;
```

**Concepts practiced:**

- Creating a CTE to calculate total spending per customer with `SUM()`
- Grouping orders by `customer_id` to produce one spending total per customer
- Referencing the first CTE from a second CTE
- Using `AVG()` to calculate the average across customer-level spending totals
- Using `CROSS JOIN` to make the single average value available to every customer
- Comparing each customer's total spending against the average customer spending
- Using `WHERE` with `>` to return only customers spending strictly above average
- Including all order statuses because the question does not specify a status filter

**Implementation note:** The `INNER JOIN` in `top_spenders` includes customers with at least one order. Customers without orders are not included in the average-spending calculation.

---

### 25. Find Cities Above Average Revenue

Create a CTE containing revenue by city.

Then calculate the average city revenue.

Return cities whose revenue is above the average city revenue.

Return:

- `city`
- `total_revenue`

### ✅ Solution — Question 25

```sql
WITH CityRevenue AS (
    SELECT
        c.city,
        SUM(o.amount) AS total_revenue
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.city
)
SELECT
    city,
    total_revenue
FROM CityRevenue
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM CityRevenue
);
```

**Concepts practiced:**

- Creating a CTE to calculate total revenue for each city
- Joining `customers` and `orders` using `customer_id`
- Using `SUM()` and `GROUP BY` to produce city-level revenue
- Referencing the same CTE in the outer query and scalar subquery
- Using `AVG()` to calculate the average across city-level revenue totals
- Comparing each city's revenue against the average city revenue
- Using `WHERE` with `>` to return only cities strictly above the average
- Including all order statuses because the question does not specify a status filter

**Implementation note:** The average is calculated from the city-level totals in `CityRevenue`, so each city contributes one value to the average. The CTE is referenced again rather than recalculating city revenue in a separate aggregation.

---

# 🟢 Level 6 --- CTE + Time-Based Analytics

Now apply CTEs to date-based analysis.

---

### 26. Monthly Revenue Report

Create a CTE that calculates completed revenue for each month.

Return:

- `month`
- `monthly_revenue`

You can use:

```sql
DATEFROMPARTS(
    YEAR(order_date),
    MONTH(order_date),
    1
)
```

as the month.

### ✅ Solution — Question 26

```sql
WITH MonthlyRevenueCTE AS (
    SELECT
        DATEFROMPARTS(
            YEAR(order_date),
            MONTH(order_date),
            1
        ) AS month,
        SUM(amount) AS monthly_revenue
    FROM orders
    WHERE status = 'Completed'
    GROUP BY
        DATEFROMPARTS(
            YEAR(order_date),
            MONTH(order_date),
            1
        )
)
SELECT
    month,
    monthly_revenue
FROM MonthlyRevenueCTE
ORDER BY month;
```

**Concepts practiced:**

- Creating a CTE to calculate monthly revenue
- Filtering orders to include only `Completed` orders
- Using `YEAR()` and `MONTH()` to extract date components
- Using `DATEFROMPARTS()` to create a consistent first-of-month date
- Using `SUM()` to calculate total revenue for each month
- Grouping by the same month expression used in the `SELECT` list
- Selecting the monthly results from the CTE
- Using `ORDER BY month` to display the report chronologically

---

### 27. Find the Best Revenue Month

First create a CTE containing monthly revenue.

Then find the month with the highest revenue.

Return:

- `month`
- `monthly_revenue`

You may use `TOP 1`.

### ✅ Solution — Question 27

```sql
WITH MonthlyRevenue AS (
    SELECT
        DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1) AS [month],
        SUM(amount) AS monthly_revenue
    FROM orders
    WHERE status = 'Completed'
    GROUP BY FORMAT(order_date, 'yyyy-MM')
)
SELECT TOP 1
    [month],
    monthly_revenue
FROM MonthlyRevenue
ORDER BY monthly_revenue DESC, [month] DESC;
```

**Concepts practiced:**

- Creating a CTE to calculate monthly revenue
- Using `DATEFROMPARTS()`, `YEAR()`, and `MONTH()` to represent each month as a date
- Filtering orders to include only `Completed` orders
- Using `SUM()` to calculate monthly revenue
- Using `TOP 1` to return the month with the highest revenue
- Sorting by revenue in descending order
- Adding the month as a secondary sort to make tied results deterministic

**Implementation issue to fix:** The uploaded SQL selects a `DATEFROMPARTS(...)` expression but groups by `FORMAT(order_date, 'yyyy-MM')`. These expressions do not match, so SQL Server will reject the query because the selected month expression is not grouped or aggregated. Change the `GROUP BY` expression to `DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1)` to make the implementation executable. Until that correction is made in the SQL file, Question 27 should not be treated as verified complete.

---

### 28. Find Months Above Average Revenue

Create a CTE containing monthly revenue.

Then calculate the average monthly revenue.

Return months where revenue is greater than the average monthly revenue.

Return:

- `month`
- `monthly_revenue`

Pattern:

```text
CTE
   ↓
aggregate
   ↓
comparison
```

### ✅ Solution — Question 28

```sql
WITH MonthlyRevenue AS (
    SELECT
        DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1) AS [month],
        SUM(amount) AS monthly_revenue
    FROM orders
    WHERE status = 'Completed'
    GROUP BY DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1)
)
SELECT
    [month],
    monthly_revenue
FROM MonthlyRevenue
WHERE monthly_revenue > (
    SELECT AVG(monthly_revenue)
    FROM MonthlyRevenue
)
ORDER BY [month];
```

**Concepts practiced:**

- Creating a CTE to calculate monthly revenue
- Filtering orders to include only `Completed` orders
- Using `YEAR()` and `MONTH()` to extract date components
- Using `DATEFROMPARTS()` to create a consistent first-of-month date
- Using `SUM()` to calculate revenue for each month
- Grouping by the same month expression used in the `SELECT` list
- Using a scalar subquery to calculate the average of the monthly revenue totals
- Comparing each month's revenue against the average monthly revenue
- Using `WHERE` with `>` to return only months strictly above the average
- Using `ORDER BY [month]` to display the results chronologically

**Implementation note:** The average is calculated from the monthly totals produced by `MonthlyRevenue`, not from individual order amounts. Only `Completed` orders contribute to the monthly revenue and its average.

---

# 🏆 Level 7 --- Beginner Boss Challenges

These are still beginner-level because no advanced SQL techniques are
introduced. The challenge is learning how to break a business problem
into multiple analytical stages.

---

### 29. Customer Value Analysis

Management wants a basic customer performance report.

Build the analysis using CTEs.

Calculate:

- total customer spending
- total number of orders
- average order amount

Then join the results with the customer table.

Return:

- `customer_id`
- `customer_name`
- `city`
- `total_spending`
- `order_count`
- `average_order_amount`

Suggested thinking:

```text
orders
   / \
  /   \
 ↓     ↓
CTE    CTE
spending  order count
  \     /
   \   /
    CTE / analysis
         ↓
     customers
         ↓
    final report
```

---

### 30. 🏆 Beginner Boss Challenge --- Customer Analytics Pipeline

This is the final Beginner CTE challenge.

The business wants to identify its most valuable customers.

Build the analysis using multiple CTEs.

#### CTE 1 --- Completed Orders

Create a dataset containing only completed orders.

#### CTE 2 --- Customer Spending

Calculate:

- `customer_id`
- `total_spending`

from CTE 1.

#### CTE 3 --- Customer Order Count

Calculate:

- `customer_id`
- `order_count`

from CTE 1.

#### CTE 4 --- Customer Average Order

Calculate:

- `customer_id`
- `average_order_amount`

from CTE 1.

#### Final Query

Join the CTE results with `customers`.

Return:

- `customer_id`
- `customer_name`
- `city`
- `total_spending`
- `order_count`
- `average_order_amount`

Then return only customers who satisfy:

```text
total_spending > 100000
```

Analytical pipeline:

```text
                 orders
                    │
                    ▼
        ┌─────────────────────┐
        │ CTE 1               │
        │ Completed Orders    │
        └──────────┬──────────┘
                   │
          ┌────────┼────────┐
          ▼        ▼        ▼
       CTE 2     CTE 3    CTE 4
      Spending   Orders   Average
          │        │        │
          └────────┼────────┘
                   ▼
               customers
                   │
                   ▼
             Final Report
                   │
                   ▼
         High-Value Customers
```

---

# 🧠 What These 30 Questions Teach

The goal is **not** to memorize 30 different CTE tricks.

Instead, these exercises teach a small number of reusable analytical patterns.

## Pattern 1 --- Simple CTE

```sql
WITH filtered_data AS (
    SELECT ...
    FROM ...
    WHERE ...
)
SELECT *
FROM filtered_data;
```

---

## Pattern 2 --- CTE + Aggregation

```sql
WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_sales;
```

---

## Pattern 3 --- CTE + Filtering Aggregate

```sql
WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_sales
WHERE total_spending > 100000;
```

---

## Pattern 4 --- CTE + JOIN

```sql
WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spending
    FROM orders
    GROUP BY customer_id
)
SELECT
    c.customer_name,
    cs.total_spending
FROM customers AS c
JOIN customer_sales AS cs
    ON c.customer_id = cs.customer_id;
```

---

## Pattern 5 --- Multiple CTEs

```sql
WITH sales AS (
    ...
),
order_counts AS (
    ...
),
averages AS (
    ...
)
SELECT ...
FROM sales
JOIN order_counts ...
JOIN averages ...;
```

---

## Pattern 6 --- CTE → Aggregate → Compare

This is one of the most important analytical patterns in the project:

```text
Raw Data
   ↓
CTE
   ↓
Calculate metric
   ↓
Another calculation
   ↓
Compare
   ↓
Business answer
```

For example:

> Which customers spend more than the average customer?

This is really an **analytical thinking problem**. The CTE provides a clean way to break the problem into stages.

---

# 🗺️ CTE Learning Roadmap

The CTE curriculum is intentionally progressive:

---

Level Questions Focus

---

🟢 Beginner 1--30 Basic CTEs,
aggregation, joins,
multiple CTEs

🟡 Intermediate 31--60 Multi-stage
analytics, complex
business logic

🔴 Advanced 61--90 Complex analytical
pipelines and
real-world SQL
problems

---

Window functions are kept separate from this CTE curriculum unless a particular problem genuinely requires them, as in Question 17.

---

# 📚 Overall SQL Learning Path

```text
SQL Fundamentals
       ↓
JOINs
       ↓
GROUP BY / HAVING
       ↓
20 SQL Analytical Problems ✅
       ↓
🟢 30 CTE Beginner Problems ← YOU ARE HERE
       ↓
🟡 30 CTE Intermediate
       ↓
🔴 30 CTE Advanced
       ↓
Window Functions
       ↓
Advanced Analytics SQL
```

The objective is to develop the habit of thinking about SQL as a **series of analytical steps**, rather than trying to write one giant query.

## 🏁 Current Completion Status

```text
🟢 Beginner CTE
├── 01. Find High-Value Orders      ✅
├── 02. Find Completed Orders      ✅
├── 03. Karachi Customers          ✅
├── 04. Expensive Products         ✅
├── 05. Recent Customers           ✅
├── 06. Calculate Total Revenue    ✅
├── 07. Revenue by Customer        ✅
├── 08. High-Spending Customers     ✅
├── 09. Average Order Amount        ✅
├── 10. Customers With >3 Orders    ✅
├── 11. Customer Spending Report    ✅
├── 12. High-Value Customer Report  ✅
├── 13. Customer Order Count Report ✅
├── 14. Customers With Completed Orders ✅
├── 15. City Revenue Report         ✅
├── 16. High-Value Customer Identification ✅
├── 17. Compare Orders With Previous Order ✅
├── 18. Large Orders vs Average Order  ✅
├── 19. High-Spending Customers With Their Order Count ✅
├── 20. Customer Performance Summary ✅
├── 21. Find the Highest-Spending City ✅
├── 22. Find the Highest-Spending Customer ✅
├── 23. Find Products Above Average Price ✅
├── 24. Find Customers Above Average Spending ✅
├── 25. Find Cities Above Average Revenue ✅
├── 26. Monthly Revenue Report     ✅
├── 27. Find the Best Revenue Month ⚠️ (GROUP BY mismatch to fix)
├── 28. Find Months Above Average Revenue ✅
└── 29–30                          ⬜
```

**Progress: 27 / 30 completed (Question 27 requires a SQL correction; Question 28 is complete)**

---

# 📁 Project Structure

```text
cte-sql-30-practice-questions/
├── level_0_schema_design.sql
├── level_1_understanding_basic_cte.sql
├── level_2_cte__aggregation.sql
├── level_3_cte_with_join.sql
├── level_4_multiple_ctes.sql
├── level_5_cte__business_analytics.sql
├── level_6_cte__time_based_analytics.sql
└── README.md
```

The schema file contains the database creation, table definitions, relationships, and sample data. The level-specific SQL files contain the CTE practice solutions.

---

# 🚀 How to Use This Project

### 1. Create the database

Open `level_0_schema_design.sql` in **SQL Server Management Studio (SSMS)** or another SQL Server-compatible environment and execute the script.

### 2. Confirm the database

```sql
USE CTE_Practice_DB;
GO
```

### 3. Check the tables

```sql
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;
```

### 4. Start with Question 1

Write your own CTE solution before looking for help.

### 5. Progress sequentially

Complete:

```text
1 → 5
   ↓
6 → 10
   ↓
11 → 15
   ↓
16 → 20
   ↓
21 → 25
   ↓
26 → 28
   ↓
29 → 30
```

The difficulty increases gradually, so avoid jumping directly to Question 30.

---

# 🎯 Learning Objective

By the end of these 30 exercises, you should be comfortable using CTEs to:

- Filter datasets
- Aggregate data
- Calculate customer metrics
- Count records
- Join CTE results with tables
- Build multiple CTEs
- Compare individual metrics with averages
- Analyze revenue by city
- Analyze revenue by month
- Build simple analytical pipelines
- Break business questions into logical SQL stages

**Next step:** Complete the 30 beginner CTE problems before moving to the **30 Intermediate CTE Practice Questions**. 💪🔥
