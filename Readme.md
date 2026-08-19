# 🛒 Zepto E-commerce SQL Data Analysis

A SQL-based data analysis project focused on exploring and analyzing **Zepto e-commerce inventory data** to uncover insights related to product pricing, discounts, inventory, stock availability, and potential revenue.

This project demonstrates a practical **Data Analyst workflow using SQL**, starting from database creation and data exploration to data cleaning and business-focused analysis.

---

## 📌 Project Overview

E-commerce platforms generate large amounts of product and inventory data. Analyzing this data can help businesses understand pricing strategies, product availability, discounts, and inventory distribution.

The objective of this project is to analyze Zepto's product inventory dataset using SQL and answer practical business questions such as:

* Which products offer the highest discounts?
* Which products have the highest MRP?
* Which products are currently out of stock?
* Which categories have the highest average discounts?
* What is the potential revenue across different product categories?
* Which products provide better value based on price per gram?
* How is inventory distributed across product categories?

---

## 🎯 Project Objectives

The main objectives of this project are:

* Explore and understand the structure of the e-commerce dataset
* Identify missing, duplicate, and inconsistent data
* Clean and prepare the dataset for analysis
* Analyze product pricing and discount patterns
* Evaluate inventory and stock availability
* Identify high-value and heavily discounted products
* Calculate potential revenue by product category
* Perform product segmentation based on weight
* Generate business-focused insights using SQL

---

## 🗂️ Dataset

The dataset contains product-level inventory information from Zepto's e-commerce catalog.

Each row represents a **product SKU** and contains information about its category, pricing, discount, inventory quantity, weight, and stock availability.

### Dataset Columns

| Column                   | Description                                   |
| ------------------------ | --------------------------------------------- |
| `sku_id`                 | Unique identifier for each product SKU        |
| `name`                   | Product name                                  |
| `category`               | Product category                              |
| `mrp`                    | Maximum Retail Price                          |
| `discountPercent`        | Discount percentage applied to the product    |
| `availableQuantity`      | Number of units currently available           |
| `discountedSellingPrice` | Final selling price after discount            |
| `weightInGms`            | Product weight in grams                       |
| `outOfStock`             | Indicates whether the product is out of stock |
| `quantity`               | Quantity/units associated with the product    |

---

## 🛠️ Tech Stack

* **SQL**
* **MySQL**
* **MySQL Workbench**
* **CSV Dataset**
* **Git & GitHub**

---

## 🔄 Project Workflow

### 1. Database & Table Creation

Created a structured database table to store the Zepto product inventory data.

The table was designed with appropriate data types for:

* Product information
* Pricing
* Discounts
* Inventory quantities
* Product weight
* Stock availability

---

### 2. Data Import

The raw CSV dataset was imported into MySQL.

During the import process, data types and column mappings were checked to ensure that the dataset was loaded correctly.

---

### 3. Data Exploration

SQL queries were used to understand the dataset and identify potential data-quality issues.

The exploration included:

* Counting total records
* Viewing sample records
* Identifying unique product categories
* Checking NULL values
* Checking duplicate products
* Analyzing stock availability
* Examining pricing distributions
* Identifying unusual or invalid values

---

### 4. Data Cleaning

The dataset was cleaned before performing the final analysis.

Key cleaning activities included:

* Handling missing values
* Identifying duplicate records
* Identifying invalid pricing values
* Checking inconsistent inventory values
* Converting pricing values where required
* Validating product and category information

---

## 📊 SQL Analysis

The project uses SQL to answer several business-oriented questions.

### 🔹 Product & Pricing Analysis

* Identify the top products based on discount percentage
* Find products with the highest MRP
* Identify products with minimal discounts
* Analyze discounted selling prices
* Compare MRP with selling price

### 🔹 Inventory Analysis

* Analyze available inventory
* Identify out-of-stock products
* Find products with high inventory levels
* Analyze inventory distribution across categories

### 🔹 Category Analysis

* Identify the number of products in each category
* Calculate average discounts by category
* Compare pricing across categories
* Identify categories with higher inventory levels

### 🔹 Revenue Analysis

Potential revenue was analyzed using product price and available inventory quantities.

This helps estimate the revenue contribution of different products and categories.

### 🔹 Product Value Analysis

Price-per-gram analysis was performed to identify products that provide better value relative to their weight.

Products were also grouped into different weight segments for further analysis.

---

## 💡 Key Business Questions

Some of the key questions addressed in this project include:

1. What are the top 10 products with the highest discounts?
2. Which products have the highest MRP?
3. Which high-value products are currently out of stock?
4. Which categories offer the highest average discounts?
5. What is the potential revenue by category?
6. Which products have an MRP above a specific threshold but receive low discounts?
7. Which products provide the best value based on price per gram?
8. How is inventory distributed across product categories?
9. Which categories have the highest total inventory weight?
10. How many products are currently out of stock?

---

## 🧠 Skills Demonstrated

This project demonstrates practical knowledge of:

* SQL querying
* Data exploration
* Data cleaning
* Filtering and sorting
* Aggregations
* `GROUP BY`
* `HAVING`
* `CASE WHEN`
* Aggregate functions
* Subqueries
* Common Table Expressions (CTEs)
* Window functions
* Business-oriented data analysis
* Inventory analysis
* Revenue analysis

---

## 📁 Repository Structure

```text
zepto-SQL-data-analysis-project/
│
├── README.md
├── Zepto_SQL_Data_Analysis.sql
└── zepto_v2.csv
```

---

## 🚀 How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/maheshairborne/zepto-SQL-data-analysis-project.git
```

## 📈 Project Outcome

This project demonstrates how SQL can be used to transform raw e-commerce inventory data into meaningful business insights.

The analysis focuses on:

**Raw Data → Data Cleaning → Exploration → SQL Analysis → Business Insights**

It provides practical experience with the type of SQL-based analysis commonly used in **Data Analyst, Business Analyst, and E-commerce Analytics** roles.

---

## 🔮 Future Improvements

Potential improvements to this project include:

* Build an interactive **Power BI dashboard**
* Perform deeper category-level analysis
* Analyze pricing and discount relationships
* Create inventory performance KPIs
* Add time-based sales data for trend analysis
* Develop automated reporting using SQL and Power BI

---

## 👨‍💻 About Me

I'm **Mahesh**, an aspiring Data Analyst passionate about using data to solve business problems and uncover meaningful insights.

### 🔧 Skills

* SQL
* Python
* Power BI
* Microsoft Excel
* Data Cleaning
* Exploratory Data Analysis
* DAX
* Power Query

---

## ⭐ Project Repository

If you found this project useful, feel free to **star ⭐ the repository**.


## 📜 License

This project is intended for **educational and portfolio purposes**.
