# SQL RETAIL SALES ANALYSIS – P1

## 1. PROJECT OVERVIEW

This project is based on retail sales data. The main objective of this project is to analyse sales, customer behaviour, product categories and monthly sales trends using SQL.

In this project, I used PostgreSQL to clean, explore and analyse retail sales data. I also solved 10 business questions to get useful insights from the dataset.

## 2. TOOLS & TECHNOLOGIES

- PostgreSQL
- pgAdmin
- SQL

## 3. DATABASE & DATASET INFORMATION

**Database Name:** `sql_project_p2`

**Table Name:** `retail_sales`

**Dataset Columns:**

- transactions_id
- sale_date
- sale_time
- customer_id
- gender
- age
- category
- quantiy
- price_per_unit
- cogs
- total_sale

## 4. DATA CLEANING

Data cleaning is an important step before analysing any dataset. First, I created the database and table, imported the CSV file and checked for missing values.

### 4.1 Create Database

```sql
CREATE DATABASE sql_project_p2;
```

### 4.2 Create Table

```sql
DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantiy INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);
```

### 4.3 Check NULL Values

```sql
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR gender IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```

### 4.4 Delete Records with NULL Values

```sql
DELETE FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR gender IS NULL
   OR quantiy IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
```

**Finding:** Checked the important columns for missing values and removed records containing NULL values in those columns.

## 5. DATA EXPLORATION

After cleaning the dataset, I performed basic exploration to understand the available records, customers and product categories.

### 5.1 Find Total Records

```sql
SELECT COUNT(*)
FROM retail_sales;
```

**Finding:** Counted the total number of records available in the dataset.

### 5.2 Find Total Unique Customers

```sql
SELECT COUNT(DISTINCT customer_id)
FROM retail_sales;
```

**Finding:** Calculated the number of unique customers in the dataset.

### 5.3 Find Total Unique Categories

```sql
SELECT COUNT(DISTINCT category)
FROM retail_sales;
```

**Finding:** Identified the total number of different product categories.

### 5.4 View All Product Categories

```sql
SELECT DISTINCT category
FROM retail_sales;
```

**Finding:** Displayed all unique product categories available in the dataset.

## 6. DATA ANALYSIS & FINDINGS

In this section, I solved 10 business questions using SQL to analyse retail sales data and understand business performance.

### 1**. Retrieve All Sales on a Specific Date

**Question:** Write a SQL query to find all sales transactions that happened on 5 November 2022.

**SQL Query:**

```sql
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
```

**Finding:** Retrieved all sales transactions made on 5 November 2022.

### 2**. Find Clothing Transactions in November

**Question:** Find all transactions where the category is Clothing, the quantity is 4 or more, and the sale happened in November 2022.

**SQL Query:**

```sql
SELECT *
FROM retail_sales
WHERE category = 'Clothing'
AND quantiy >= 4
AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11';
```

**Finding:** Identified clothing transactions with a quantity of 4 or more during November 2022.

### 3**. Calculate Total Sales by Category

**Question:** Find the total sales amount and total number of transactions for each product category.

**SQL Query:**

```sql
SELECT
    category,
    SUM(total_sale) AS Net_Sale,
    COUNT(*) AS Total_Sales
FROM retail_sales
GROUP BY category;
```

**Finding:** Calculated category-wise total sales and transaction counts to compare sales performance across product categories.

### 4**. Find the Average Age of Beauty Category Customers

**Question:** Find the average age of customers who purchased products from the Beauty category.

**SQL Query:**

```sql
SELECT
    ROUND(AVG(age), 2) AS Average_Age
FROM retail_sales
WHERE category = 'Beauty';
```

**Finding:** Calculated the average age of customers who purchased Beauty products.

### 5**. Find High-Value Transactions

**Question:** Find all transactions where the total sale amount is 1,000 or more.

**SQL Query:**

```sql
SELECT *
FROM retail_sales
WHERE total_sale >= 1000;
```

**Finding:** Identified high-value transactions where the total sale amount was 1,000 or more.

### 6**. Count Transactions by Gender in Each Category

**Question:** Find the number of transactions made by each gender in every product category.

**SQL Query:**

```sql
SELECT
    category,
    gender,
    COUNT(*) AS Total_Transactions
FROM retail_sales
GROUP BY category, gender;
```

**Finding:** Compared the number of transactions made by male and female customers across different product categories.

### 7**. Find the Best-Selling Month in Each Year

**Question:** Find the average sales for each month and identify the month with the highest average sales in every year.

**SQL Query:**

```sql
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
        ) AS sales_rank
    FROM retail_sales
    GROUP BY 1, 2
) AS T1
WHERE sales_rank = 1;
```

**Finding:** Identified the month with the highest average sales in each year using the RANK() window function.

### 8**. Find the Top 5 Customers by Total Sales

**Question:** Identify the top 5 customers who spent the highest total amount.

**SQL Query:**

```sql
SELECT
    customer_id,
    SUM(total_sale) AS Total_Sale
FROM retail_sales
GROUP BY customer_id
ORDER BY Total_Sale DESC
LIMIT 5;
```

**Finding:** Identified the top five customers based on their total purchase amount.

### 9**. Find Unique Customers in Each Category

**Question:** Find the number of unique customers who purchased products from each category.

**SQL Query:**

```sql
SELECT
    category,
    COUNT(DISTINCT customer_id) AS Unique_Customers
FROM retail_sales
GROUP BY category;
```

**Finding:** Counted unique customers in each category without counting the same customer more than once within that category.

### 10**. Analyse Orders by Time Shift

**Question:** Categorise orders into Morning, Afternoon and Evening shifts and count the total orders in each shift.

**SQL Query:**

```sql
WITH hourly_sale AS
(
    SELECT *,
        CASE
            WHEN EXTRACT(HOUR FROM sale_time) <= 12
                THEN 'MORNING'
            WHEN EXTRACT(HOUR FROM sale_time) <= 17
                THEN 'AFTERNOON'
            ELSE 'EVENING'
        END AS shift
    FROM retail_sales
)

SELECT
    shift,
    COUNT(*) AS Total_Orders
FROM hourly_sale
GROUP BY shift;
```

**Finding:** Categorised orders into three time shifts and calculated the total number of orders in each shift.

## 7. SQL CONCEPTS USED

During this project, I used the following SQL concepts:

- CREATE DATABASE
- CREATE TABLE
- DROP TABLE
- SELECT
- WHERE
- DELETE
- IS NULL
- DISTINCT
- COUNT()
- COUNT(DISTINCT)
- SUM()
- AVG()
- ROUND()
- GROUP BY
- ORDER BY
- LIMIT
- CASE WHEN
- Common Table Expression (CTE)
- Window Functions
- RANK()
- PARTITION BY
- EXTRACT()
- TO_CHAR()

## 8. PROJECT LEARNINGS

Through this project, I learned how to:

- Create databases and tables in PostgreSQL.
- Import CSV data into PostgreSQL.
- Check and clean missing values.
- Explore and understand a dataset.
- Write SQL queries to solve business questions.
- Calculate sales using aggregate functions.
- Analyse customer behaviour and product categories.
- Find top customers and monthly sales trends.
- Use CTEs and window functions for data analysis.

## 9. CONCLUSION

This Retail Sales Analysis project helped me improve my practical knowledge of SQL and PostgreSQL.

By solving 10 business questions, I gained experience in data cleaning, data exploration, sales analysis and customer analysis.

This project helped me understand how SQL can be used to convert raw retail data into meaningful business insights.

---

**Project Name:** SQL Retail Sales Analysis – P1

**Database:** sql_project_p2

**Table:** retail_sales

**Tool:** PostgreSQL
