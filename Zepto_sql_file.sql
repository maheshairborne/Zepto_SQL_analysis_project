USE zepto_project;

CREATE TABLE zepto(
sku_id INT auto_increment PRIMARY KEY UNIQUE,
category VARCHAR (120),
Name VARCHAR (150) NOT NULL,
mrp DECIMAL(8,2) ,
discountPercent DECIMAL(5,2),
availableQuantity INT,
discountedSellingPrice DECIMAL(10,2),
weightINGrams INT,
outOfStock BOOLEAN,
quantity INT
);

-- Data Exploration

-- Count the rows
SELECT COUNT(*) 
FROM zepto; 

-- Sample Data
SELECT * FROM zepto;

-- Null Values
SELECT * FROM zepto
WHERE Name is NULL
OR
category is NULL
OR
mrp is NULL
OR
discountPercent is NULL
OR
weightINGrams is NULL
OR
outOfStock is NULL
OR
quantity is NULL
OR
discountedSellingPrice is NULL
OR
availableQuantity is NULL;

-- Different Prodcut Category
SELECT DISTINCT category FROM zepto
ORDER by category;

-- prodcuts instock VS outofstock
SELECT outOfStock, 	COUNT(sku_id) 
from zepto
GROUP by outOfStock; 

-- product names present multiple times
SELECT DISTINCT Name, COUNT(sku_id) as Number_of_sku
FROM zepto
GROUP by Name 
having Count(sku_id)>1
ORDER BY COUNT(sku_id) DESC;

-- DATA CLEANING

-- Products with price = 0
SELECT * FROM zepto 
WHERE mrp = 0 OR discountedSellingPrice = 0;

DELETE FROM zepto
WHERE mrp = 0 OR discountedSellingPrice = 0;

-- convert paise to rupees
UPDATE zepto
SET mrp= mrp / 100.0,
discountedSellingPrice = discountedSellingPrice / 100.0;

SELECT * FROM zepto;

-- QUESTIONAIRE

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT Name, mrp, discountPercent
FROM zepto
ORDER by discountPercent DESC
LIMIT 10;

-- Q2. What are the products with high mrp but out of stock
SELECT DISTINCT Name,mrp
FROM zepto
WHERE mrp >300 AND outOfStock = 1
ORDER BY mrp DESC;

-- Q3. Calculate Estimated Revenue For each Category
SELECT DISTINCT category, 
SUM(discountedSellingPrice * availableQuantity) as Revenue
FROM zepto
Group by category
ORDER BY Revenue DESC;

-- Q4. Find all the products where mrp is greater than 500 and discount is less than 10%.
SELECT DISTINCT Name, mrp, discountPercent 
FROM Zepto 
WHERE mrp > 500 and discountPercent < 10;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT DISTINCT category, 
ROUND(AVG(discountPercent),2) as avg_discountpercent
FROM zepto
GROUP BY category
ORDER BY avg_discountpercent DESC
LIMIT 5;

-- Q6. Find the price per gram of products above 100g and sort them by best value.
SELECT DISTINCT Name, weightINGrams, discountedSellingPrice,
ROUND(discountedSellingPrice / weightINGrams, 2) as price_per_gram
FROM zepto
WHERE WeightINGrams > 100
ORDER BY price_per_gram DESC;

-- Q7. Group the products into categories like low , medium, bulk.
SELECT DISTINCT Name, weightINGrams,
CASE WHEN weightINGrams <1000 THEN 'LOW'
	WHEN weightINGrams <5000 THEN 'MEDIUM'
    ELSE 'BULK'
    END as Weight_category
FROM zepto;

-- Q8. What is the total inventory weight per category.
SELECT DISTINCT category,
SUM(WeightINGRAMS * availableQuantity) as weight_per_category
From zepto
GROUP BY category
ORDER BY weight_per_category DESC;