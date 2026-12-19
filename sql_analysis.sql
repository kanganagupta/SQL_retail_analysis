
==========================================
SQL RETAIL SALES ANALYSIS - P1
Database: sql_project_retail
PostgreSQL 17
==========================================


STEP 1: CREATE DATABASE
Run this separately if the database does not exist.
CREATE DATABASE sql_project_retail;


-- STEP 2: CREATE TABLE

DROP TABLE IF EXISTS public.retail_sales;

CREATE TABLE public.retail_sales
(
    transaction_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);


-- STEP 3: DISPLAY TABLE

SELECT *
FROM public.retail_sales
LIMIT 10;


-- STEP 4: CHECK TOTAL RECORDS

SELECT COUNT(*)
FROM public.retail_sales;



-- ==========================================
-- DATA CLEANING
-- ==========================================


-- Check NULL transaction IDs

SELECT *
FROM public.retail_sales
WHERE transaction_id IS NULL;


-- Check NULL sale dates

SELECT *
FROM public.retail_sales
WHERE sale_date IS NULL;


-- Check NULL sale times

SELECT *
FROM public.retail_sales
WHERE sale_time IS NULL;


-- Check all missing values

SELECT *
FROM public.retail_sales
WHERE
    transaction_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR gender IS NULL
    OR category IS NULL
    OR quantity IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL;


-- Delete records containing NULL values

DELETE FROM public.retail_sales
WHERE
    transaction_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR gender IS NULL
    OR category IS NULL
    OR quantity IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL;


-- ==========================================
-- DATA EXPLORATION
-- ==========================================


-- How many sales do we have?

SELECT COUNT(*) AS total_sale
FROM public.retail_sales;


-- How many unique customers do we have?

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM public.retail_sales;


-- Find all unique categories

SELECT DISTINCT category
FROM public.retail_sales;


-- ==========================================
-- DATA ANALYSIS & BUSINESS KEY PROBLEMS
-- ==========================================


-- Q.1 Retrieve all columns for sales made on '2022-11-05'

SELECT *
FROM public.retail_sales
WHERE sale_date = '2022-11-05';


-- Q.2 Retrieve all transactions where category is
-- Clothing and quantity sold is more than 10
-- in November 2022

SELECT *
FROM public.retail_sales
WHERE
    category = 'Clothing'
    AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
    AND quantity > 10;


-- Q.3 Calculate total sales for each category

SELECT
    category,
    SUM(total_sale) AS net_sale,
    COUNT(*) AS total_orders
FROM public.retail_sales
GROUP BY 1;


-- Q.4 Find average age of customers who purchased
-- items from the Beauty category

SELECT
    ROUND(AVG(age), 2) AS avg_age
FROM public.retail_sales
WHERE category = 'Beauty';


-- Q.5 Find all transactions where total_sale is greater than 1000

SELECT *
FROM public.retail_sales
WHERE total_sale > 1000;


-- Q.6 Find total number of transactions made by
-- each gender in each category

SELECT
    category,
    gender,
    COUNT(*) AS total_trans
FROM public.retail_sales
GROUP BY
    category,
    gender
ORDER BY 1;


-- Q.7 Calculate average sale for each month.
-- Find best-selling month in each year

SELECT
    year,
    month,
    avg_sale
FROM
(
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale,
        RANK() OVER
        (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY AVG(total_sale) DESC
        ) AS rank
    FROM public.retail_sales
    GROUP BY 1, 2
) AS t1
WHERE rank = 1;


-- Q.8 Find top 5 customers based on highest total sales

SELECT
    customer_id,
    SUM(total_sale) AS total_sales
FROM public.retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;


-- Q.9 Find number of unique customers who
-- purchased items from each category

SELECT
    category,
    COUNT(DISTINCT customer_id) AS cnt_unique_cs
FROM public.retail_sales
GROUP BY category;


-- Q.10 Create shifts and calculate number of orders
-- Morning <=12, Afternoon Between 12 & 17, Evening >17

WITH hourly_sale AS
(
    SELECT *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) < 12
                THEN 'Morning'

            WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17
                THEN 'Afternoon'

            ELSE 'Evening'
        END AS shift
    FROM public.retail_sales
)

SELECT
    shift,
    COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;


-- ==========================================
-- END OF PROJECT
-- ==========================================
