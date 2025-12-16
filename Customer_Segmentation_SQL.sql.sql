USE project_shopping_trends;


SHOW TABLES;
SELECT * FROM shopping LIMIT 10;


SHOW COLUMNS FROM shopping;


SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS missing_age,
    SUM(CASE WHEN Purchase_Amount_USD IS NULL THEN 1 ELSE 0 END) AS missing_amount
FROM shopping;

SELECT 
    Category,
    COUNT(*) AS transactions,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_amount,
    ROUND(SUM(Purchase_Amount_USD), 2) AS total_revenue,
    ROUND(AVG(Review_Rating), 2) AS avg_rating
FROM shopping
GROUP BY Category
ORDER BY total_revenue DESC;

SELECT 
    Category,
    COUNT(*) AS tx,
    SUM(CASE WHEN Discount_Applied='Yes' THEN 1 ELSE 0 END) AS discounted_tx,
    ROUND(SUM(CASE WHEN Promo_Code_Used='Yes' THEN 1 ELSE 0 END)/COUNT(*), 2) AS promo_rate,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_amount
FROM shopping
GROUP BY Category
ORDER BY promo_rate DESC;

SELECT 
    Category,
    COUNT(*) AS tx,
    SUM(CASE WHEN Discount_Applied='Yes' THEN 1 ELSE 0 END) AS discounted_tx,
    ROUND(SUM(CASE WHEN Promo_Code_Used='Yes' THEN 1 ELSE 0 END)/COUNT(*), 2) AS promo_rate,
    ROUND(AVG(Purchase_Amount_USD), 2) AS avg_amount
FROM shopping
GROUP BY Category
ORDER BY promo_rate DESC;

SELECT
  CASE 
       WHEN Age < 25 THEN '<25'
       WHEN Age BETWEEN 25 AND 34 THEN '25-34'
       WHEN Age BETWEEN 35 AND 44 THEN '35-44'
       WHEN Age BETWEEN 45 AND 54 THEN '45-54'
       ELSE '55+' 
  END AS age_group,
  Payment_Method,
  COUNT(*) AS tx_count,
  ROUND(AVG(Purchase_Amount_USD),2) AS avg_purchase
FROM shopping
GROUP BY age_group, Payment_Method
ORDER BY age_group;




SELECT 
    Season,
    COUNT(*) AS tx_count,
    ROUND(AVG(Purchase_Amount_USD),2) AS avg_purchase,
    ROUND(SUM(Purchase_Amount_USD),2) AS total_revenue
FROM shopping
GROUP BY Season
ORDER BY total_revenue DESC;

SELECT 
    Location,
    COUNT(*) AS tx_count,
    ROUND(AVG(Purchase_Amount_USD),2) AS avg_purchase,
    ROUND(SUM(Purchase_Amount_USD),2) AS total_revenue
FROM shopping
GROUP BY Location
ORDER BY total_revenue DESC;

SELECT 
    Customer_ID,
    Age,
    Gender,
    AVG(Purchase_Amount_USD) AS avg_spend,
    SUM(Purchase_Amount_USD) AS total_spend,
    COUNT(*) AS total_transactions,
    AVG(Review_Rating) AS avg_rating,
    SUM(CASE WHEN Discount_Applied='Yes' THEN 1 ELSE 0 END) AS discount_usage,
    SUM(CASE WHEN Promo_Code_Used='Yes' THEN 1 ELSE 0 END) AS promo_usage,
    COUNT(DISTINCT Category) AS unique_categories
FROM shopping
GROUP BY Customer_ID;





