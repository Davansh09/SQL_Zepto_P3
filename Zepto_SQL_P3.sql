                          ---------ZEPTO SQL PROJRCT------

CREATE TABLE zepto(
                   sku_id SERIAL PRIMARY KEY,
                   Category	VARCHAR(120),
				   name VARCHAR(150) NOT NULL,
				   mrp NUMERIC(8,2), 
				   discountPercent NUMERIC(5,2),
				   availableQuantity INTEGER,
				   discountedSellingPrice NUMERIC(8,2),
				   weightInGms INT,
				   outOfStock BOOLEAN,
				   quantity INT

);

                         ----------DATA EXPLORATION----------
SELECT COUNT (*) FROM zepto;
SELECT * FROM zepto;

                         -----------NULL VALUES--------


SELECT * FROM zepto
WHERE name IS NULL
OR
 Category IS NULL
OR
 mrp IS NULL
OR
 discountPercent IS NULL
OR
 availableQuantity IS NULL
OR
 discountedSellingPrice IS NULL
OR
 weightInGms IS NULL
OR
 outOfStock IS NULL
OR
quantity IS NULL

                   -----------DIFFERENT PRODUCT CATEGORY-----------

SELECT DISTINCT category
FROM zepto
ORDER BY category;

                    -------PRODUCTS IN STOCK AND OUT OF STOCK--------

SELECT outofStock,
COUNT(sku_id) AS total_in_out_stock_products
FROM zepto
GROUP BY outofStock

                   -----------PRODUCT NAMES PRESENT MULTIPLE TIMES--------

SELECT name,
COUNT(sku_id) AS number_of_SKUs
FROM zepto
GROUP BY name
HAVING COUNT(sku_id) > 1
ORDER BY COUNT(sku_id) DESC;

                   ------------DATA CLEANING---------

SELECT * FROM zepto
WHERE mrp = 0
OR 
discountedSellingPrice = 0;

DELETE FROM zepto
WHERE 
mrp = 0;

                   ------------CONVERTING MRP(paise to rupees)------------

UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

select mrp,discountedSellingPrice from zepto;

                    -----------BUSINESS PROBLEMS-------------

--1. FIND THE TOP 10 BEST-VALUE PRODUCTS BASED ON THE DISCOUNT PERCENTAGE.

SELECT DISTINCT name, mrp,discountPercent
FROM zepto
ORDER BY discountPercent DESC
LIMIT 10;

--2 WHAT ARE THE PRODUCTS WITH HIGH MRP BUT OUT OF STOCK.

SELECT DISTINCT name,mrp
FROM zepto
WHERE outOfStock = TRUE AND mrp > 300
ORDER BY mrp DESC;

--3.CALCULATE ESTIMATED REVENUE FOR EACH CATEGORY.

SELECT category,
SUM(discountedSellingPrice * availableQuantity) AS total_revenue
FROM zepto
GROUP BY category
ORDER BY total_revenue;

--4. FIND ALL PRODUCTS WHERE MRP IS > THAN RS500 AND DISCOUNT IS < THAN 10%.

SELECT DISTINCT name,mrp,discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC,discountPercent DESC;

--5. IDENTIFY THE TOP 5 CATEGORIES OFFERING THE HIGHEST AVR DISCOUNT PERCENTAGE.

SELECT category,
ROUND(AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

--6.FIND THE PRICE PER GM FOR PRODUCTS ABOVE 100G AND SORT BY BEST VALUE.

SELECT DISTINCT name,weightinGms,discountedSellingPrice,
ROUND(discountedSellingPrice/weightinGms,2) AS price_per_gram
FROM zepto
WHERE weightinGms >= 100
ORDER BY price_per_gram;

--7.GROUP THE PRODUCTS INTO CATEGORIES LIKE LOW,MEDIUM,BULK.

SELECT DISTINCT name,weightinGms,
CASE
WHEN 
     weightinGms < 1000 THEN 'Low'
WHEN 
     weightinGms < 5000 THEN 'Medium'  
ELSE 
     'Bulk'
END AS weight_category
FROM zepto;
  
--8. WHAT IS THE TOTAL INVENTORY WEIGHT PER CATEGORY.

SELECT category,
SUM(weightinGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;

























						 