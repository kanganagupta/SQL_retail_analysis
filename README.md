# SQL Retail Sales Analysis

## Project Overview
This project focuses on analyzing retail sales data using PostgreSQL. The objective is to explore sales transactions, identify customer purchasing patterns, analyze product categories, and generate meaningful business insights using SQL queries.

The project demonstrates practical SQL skills through data cleaning, data exploration, aggregation, filtering, Common Table Expressions (CTEs), subqueries, and window functions.

## Tools & Technologies
- **Database:** PostgreSQL 17
- **SQL Editor:** pgAdmin 4
- **Language:** SQL

## Dataset Description
The dataset contains retail transaction records with the following columns:

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| sale_date | Date of transaction |
| sale_time | Time of transaction |
| customer_id | Customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Number of items purchased |
| price_per_unit | Price per item |
| cogs | Cost of goods sold |
| total_sale | Total transaction amount |

## Project Objectives

1. Perform data cleaning and handle missing values.
2. Explore retail sales data.
3. Analyze sales performance across product categories.
4. Understand customer purchasing behavior.
5. Identify top customers based on sales.
6. Analyze monthly sales performance.
7. Examine purchasing patterns across different time shifts.

## SQL Concepts Used

- SELECT and WHERE
- ORDER BY and LIMIT
- GROUP BY
- Aggregate Functions (COUNT, SUM, AVG)
- DISTINCT
- CASE WHEN
- Common Table Expressions (CTEs)
- Subqueries
- Window Functions (RANK)
- Date and Time Functions
- Data Cleaning

## Business Questions & Analysis

The project answers the following 10 business questions:

**Q1.** Retrieve all columns for sales made on November 5, 2022.

**Q2.** Retrieve all transactions where the category is Clothing and the quantity sold is more than 10 in November 2022.

**Q3.** Calculate total sales for each product category.

**Q4.** Find the average age of customers who purchased items from the Beauty category.

**Q5.** Find all transactions where total sales are greater than 1000.

**Q6.** Find the total number of transactions made by each gender in each category.

**Q7.** Calculate average sales for each month and identify the best-selling month in each year based on average transaction value.

**Q8.** Find the top 5 customers based on their highest total sales.

**Q9.** Find the number of unique customers who purchased items from each category.

**Q10.** Categorize sales into Morning, Afternoon, and Evening shifts and calculate the number of orders in each shift.

## Key SQL Techniques Demonstrated

- Data cleaning using NULL checks and DELETE.
- Sales aggregation using SUM().
- Customer analysis using COUNT(DISTINCT).
- Monthly analysis using EXTRACT().
- Ranking monthly sales using RANK() OVER().
- Shift classification using CASE WHEN.
- Data grouping using GROUP BY.

## How to Run This Project

1. Install PostgreSQL and pgAdmin 4.
2. Create a database named `sql_project_retail`.
3. Create the `retail_sales` table using the provided SQL script.
4. Import the retail sales CSV dataset into the table.
5. Execute the data cleaning queries.
6. Run the data exploration and business analysis queries.
7. Review the results in pgAdmin 4.

## Project Structure

```text
SQL_retail_analysis/
│
├── README.md
├── retail_sales.csv
└── SQL_retail_analysis.sql
```

*Update the filenames above to match the files actually uploaded to this repository.*

## Learning Outcomes

Through this project, I gained practical experience in:

- Writing SQL queries for real-world business problems.
- Cleaning and exploring structured datasets.
- Performing customer and sales analysis.
- Using PostgreSQL aggregate and window functions.
- Translating business questions into SQL queries.

## Author

**Kangana Gupta**

- GitHub: https://github.com/kanganagupta
- LinkedIn: https://linkedin.com/in/kangana-gupta

---

*This project was developed as part of my Data Analytics learning journey.*
