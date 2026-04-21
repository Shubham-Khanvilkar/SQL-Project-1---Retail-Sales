# 🛒 Retail Sales Analysis SQL Project

## 📌 Project Overview

**Project Title**: SQL_Project1_Retail_sales
**Level**: Beginner to Intermediate
**Database**: `p1_retail_db`

This project demonstrates SQL skills used by data analysts to explore, clean, and analyze retail sales data. It includes database setup, data cleaning, exploratory data analysis (EDA), and advanced business insights using SQL queries.

---

## 🎯 Objectives

* Create and structure a retail sales database
* Perform data cleaning
* Conduct exploratory data analysis (EDA)
* Solve business problems using SQL
* Build a strong data analytics portfolio project

---

## 🗂️ Database Setup

```sql
CREATE DATABASE p1_retail_db;

CREATE TABLE retail_sales
(
    transactions_id INT PRIMARY KEY,
    sale_date DATE,	
    sale_time TIME,
    customer_id INT,	
    gender VARCHAR(10),
    age INT,
    category VARCHAR(35),
    quantity INT,
    price_per_unit FLOAT,	
    cogs FLOAT,
    total_sale FLOAT
);
```

---

## 🧹 Data Cleaning

```sql
SELECT * FROM retail_sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL;

DELETE FROM retail_sales
WHERE 
    sale_date IS NULL OR sale_time IS NULL OR customer_id IS NULL OR 
    gender IS NULL OR age IS NULL OR category IS NULL OR 
    quantity IS NULL OR price_per_unit IS NULL OR cogs IS NULL;
```

---

## 📊 Exploratory Data Analysis (EDA)

```sql
SELECT COUNT(*) AS total_records FROM retail_sales;
SELECT COUNT(DISTINCT customer_id) AS total_customers FROM retail_sales;
SELECT DISTINCT category FROM retail_sales;
```

---

# 📈 Business Analysis Queries

## 🔹 Basic Queries

### 1. Sales on a specific date

```sql
SELECT * FROM retail_sales
WHERE sale_date = '2022-11-05';
```

### 2. Clothing sales with quantity > 4 in Nov 2022

```sql
SELECT * FROM retail_sales
WHERE category = 'Clothing'
AND TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
AND quantity >= 4;
```

### 3. Total sales per category

```sql
SELECT category, SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY category;
```

### 4. Average age of Beauty customers

```sql
SELECT ROUND(AVG(age),2) AS avg_age
FROM retail_sales
WHERE category = 'Beauty';
```

### 5. Transactions with sales > 1000

```sql
SELECT * FROM retail_sales
WHERE total_sale > 1000;
```

### 6. Transactions by gender and category

```sql
SELECT category, gender, COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY category, gender;
```

### 7. Best selling month each year

```sql
SELECT *
FROM (
    SELECT EXTRACT(YEAR FROM sale_date) AS year,
           EXTRACT(MONTH FROM sale_date) AS month,
           AVG(total_sale) AS avg_sale,
           RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date)
           ORDER BY AVG(total_sale) DESC) AS rank
    FROM retail_sales
    GROUP BY 1,2
) t
WHERE rank = 1;
```

### 8. Top 5 customers

```sql
SELECT customer_id, SUM(total_sale) AS total_spent
FROM retail_sales
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;
```

### 9. Unique customers per category

```sql
SELECT category, COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category;
```

### 10. Sales shift analysis

```sql
WITH shift_data AS (
SELECT *,
CASE 
WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
ELSE 'Evening'
END AS shift
FROM retail_sales)
SELECT shift, COUNT(*) AS total_orders
FROM shift_data
GROUP BY shift;
```

---

## 🔹 Advanced Queries

### 11. Top 3 categories by revenue

```sql
SELECT category, SUM(total_sale) AS revenue
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC
LIMIT 3;
```

### 12. Daily sales trend

```sql
SELECT sale_date, SUM(total_sale) AS daily_sales
FROM retail_sales
GROUP BY sale_date
ORDER BY sale_date;
```

### 13. Customer segmentation

```sql
SELECT customer_id,
SUM(total_sale) AS total_spent,
CASE 
WHEN SUM(total_sale) > 5000 THEN 'High'
WHEN SUM(total_sale) BETWEEN 2000 AND 5000 THEN 'Medium'
ELSE 'Low'
END AS segment
FROM retail_sales
GROUP BY customer_id;
```

### 14. Repeat vs new customers

```sql
SELECT 
CASE WHEN COUNT(transactions_id)=1 THEN 'New' ELSE 'Repeat' END AS type,
COUNT(customer_id)
FROM retail_sales
GROUP BY customer_id;
```

### 15. Average order value

```sql
SELECT ROUND(AVG(total_sale),2) AS avg_order_value
FROM retail_sales;
```

### 16. Highest sales day of week

```sql
SELECT TO_CHAR(sale_date,'Day') AS day,
SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY day
ORDER BY total_sales DESC;
```

### 17. Most profitable category

```sql
SELECT category, SUM(total_sale - cogs) AS profit
FROM retail_sales
GROUP BY category
ORDER BY profit DESC;
```

### 18. Top categories by quantity

```sql
SELECT category, SUM(quantity) AS total_quantity
FROM retail_sales
GROUP BY category
ORDER BY total_quantity DESC
LIMIT 5;
```

### 19. Monthly growth

```sql
SELECT EXTRACT(YEAR FROM sale_date) AS year,
EXTRACT(MONTH FROM sale_date) AS month,
SUM(total_sale) AS sales,
LAG(SUM(total_sale)) OVER(ORDER BY year, month) AS prev_sales
FROM retail_sales
GROUP BY 1,2;
```

### 20. Gender-wise average spending

```sql
SELECT gender, ROUND(AVG(total_sale),2) AS avg_spending
FROM retail_sales
GROUP BY gender;
```

### 21. Peak sales hour

```sql
SELECT EXTRACT(HOUR FROM sale_time) AS hour,
COUNT(*) AS total_orders
FROM retail_sales
GROUP BY hour
ORDER BY total_orders DESC
LIMIT 1;
```

### 22. Customer Lifetime Value

```sql
SELECT customer_id, SUM(total_sale) AS lifetime_value
FROM retail_sales
GROUP BY customer_id
ORDER BY lifetime_value DESC;
```

### 23. Category contribution %

```sql
SELECT category,
SUM(total_sale) AS sales,
ROUND(SUM(total_sale)*100.0/(SELECT SUM(total_sale) FROM retail_sales),2) AS contribution
FROM retail_sales
GROUP BY category;
```

---

## 🔍 Key Insights

* 📊 Top-performing categories identified
* 👥 Customer segmentation implemented
* 💰 Profitability analysis using COGS
* 📈 Sales trends across time analyzed
* ⏰ Peak hours and shifts identified
* 🛍 Customer lifetime value calculated

---

## 🧠 Skills Demonstrated

* SQL Aggregations
* Window Functions (RANK, LAG)
* CASE Statements
* CTEs
* Data Cleaning
* Business Analytics

---

## 🚀 How to Use

1. Clone repository
2. Create database
3. Insert dataset
4. Run SQL queries
5. Modify and explore insights

---

## 💼 Resume Highlight

> Built a Retail Sales SQL Project analyzing customer behavior, revenue trends, and profitability using advanced SQL techniques including window functions, segmentation, and time-series analysis.

---

## 👤 Author

**Shubham Khanvilkar**

---

## 📌 Reference

Dataset and base project inspiration: 

---
