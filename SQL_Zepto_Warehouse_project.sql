USE zeptp_SQL_project;
-- Data Exploration

SELECT  
COUNT(*) AS Row_count
FROM dbo.Zepto;

--Sample data 
SELECT 
TOP 10 * 
FROM dbo.zepto

-- Null Values 
SELECT *
FROM dbo.zepto
WHERE name IS NULL 
OR 
Category IS NULL 
OR 
mrp IS NULL
OR 
discountedSellingPrice IS NULL
OR 
discountPercent IS NULL
OR
availableQuantity IS NULL
OR 
weightInGms IS NULL
OR 
outOfStock IS NULL
OR 
quantity IS NULL ;


--different Product categories
SELECT
DISTINCT category
From dbo.zepto
ORDER BY category ASC

-- Product available in stock
SELECT 
outofstock,
COUNT(*)
FROM dbo.zepto
GROUP BY OutOfStock

-- Product names Present multiple times 
SELECT 
    name,
    COUNT(*) AS total_count
FROM ZEPTO
GROUP BY name
HAVING COUNT(*) > 1
ORDER BY total_count DESC;

-- DATA CLEANING 

--product where price = 0 
SELECT 
name , 
mrp
FROM ZEPTO
WHERE mrp = 0 OR DiscountedSellingPrice = 0; 

--Deleting Row where product price = 0

DELETE FROM zepto
WHERE mrp = 0 ;

--Convert Paise To Rupees 
UPDATE zepto 
SET mrp = mrp /100.0 , 
DiscountedSellingPrice = DiscountedSellingPrice/100.0

SELECT mrp ,DiscountedSellingPrice
FROM zepto

-- Q1. Find the top 10 best-value products based on the discount percentage.

SELECT DISTINCT TOP 10 
Name , 
DiscountPercent,
mrp ,
DiscountedSellingPrice
FROM zepto
ORDER BY DiscountPercent DESC

-- Q2. What are the products with high MRP but out of stock?

SELECT 
name , 
mrp  AS [High Price],
OutOfStock 
FROM ZEPTO
WHERE OutOfStock = 0 AND mrp > 300
ORDER BY  [High Price] DESC

-- Q3. Calculate estimated revenue for each category.

SELECT 
category ,
SUM(DiscountedSellingPrice * availableQuantity) AS [Total Revenue]
FROM ZEPTO
GROUP BY category 
ORDER BY [Total Revenue] DESC

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.

SELECT 
DISTINCT Name , 
mrp  Price,
DiscountPercent
FROM zepto 
WHERE mrp >500 AND DiscountPercent < 10 
ORDER BY Price DESC , discountPercent DESC
 
-- Q5. Identify the top 5 categories offering the highest average discount percentage.

SELECT 
TOP 5 
Category , 
COALESCE (AVG(discountPercent) , 0 ) AS Avg_Discount
FROM ZEPTO
GROUP BY category 
ORDER BY Avg_Discount DESC

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT 
DISTINCT name ,
weightInGMS ,
DiscountedSellingPrice ,
ROUND(DiscountedSellingPrice/ NULLIF (weightInGMS ,0)  , 2) AS [Price per Gram]
FROM zepto
WHERE weightInGMS > 100 
ORDER BY [Price per Gram] DESC

-- Q7. Group the products into categories like Low, Medium, Bulk based on their Weights in gram

SELECT DISTINCT
Name ,
category ,
weightInGMS,
CASE 
    WHEN weightInGMS < 1000 THEN 'Low'
    WHEN weightInGMS < 5000 THEN 'Medium'
    ELSE 'Bulk'
END AS weight_category 
FROM zepto

-- What is the Total Inventory weight Per Category
SELECT
    category,
    SUM(
        CAST(weightInGMS AS BIGINT) * 
        CAST(availableQuantity AS BIGINT)
    ) AS Total_Weight
FROM ZEPTO
GROUP BY category
ORDER BY Total_Weight DESC;


