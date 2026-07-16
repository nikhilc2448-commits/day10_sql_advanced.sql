CREATE DATABASE day10_sql;
USE day10_sql;

-- Day 10 Advanced SQL
-- Dataset : sample - superstore

-- 1. Find total sales for each region using CTE

WITH RegionSales AS
(
    SELECT Region,
           SUM(Sales) AS Total_Sales
    FROM `sample - superstore`
    GROUP BY Region
)

SELECT *
FROM RegionSales
WHERE Total_Sales > 100000;


-- 2. Rank customers based on sales in each region

SELECT
    Region,
    `Customer Name`,
    SUM(Sales) AS Total_Sales,

    RANK() OVER
    (
        PARTITION BY Region
        ORDER BY SUM(Sales) DESC
    ) AS Sales_Rank

FROM `sample - superstore`
GROUP BY Region, `Customer Name`;


-- 3. Running total of sales

SELECT
    `Order Date`,
    Sales,

    SUM(Sales) OVER
    (
        ORDER BY STR_TO_DATE(`Order Date`,'%m/%d/%Y'),
                 `Order ID`
    ) AS Running_Total

FROM `sample - superstore`


-- 4. Categorize sales using CASE

SELECT
    `Order ID`,
    `Customer Name`,
    Sales,

    CASE
        WHEN Sales >= 1000 THEN 'High'
        WHEN Sales >= 500 THEN 'Medium'
        ELSE 'Low'
    END AS Sales_Category

FROM `sample - superstore`


-- 5. Show sales greater than average sales

SELECT *
FROM `sample - superstore`

WHERE Sales >
(
    SELECT AVG(Sales)
    FROM `sample - superstore`
);


-- 6. Show average sales with each record

SELECT

    `Order ID`,
    `Customer Name`,
    Sales,

    (
        SELECT ROUND(AVG(Sales),2)
       FROM `sample - superstore`
    ) AS Average_Sales,

    CASE
        WHEN Sales > (SELECT AVG(Sales) FROM `sample - superstore`)
            THEN 'Above Average'
        ELSE 'Below Average'
    END AS Comparison

FROM `sample - superstore`


-- 7. Monthly sales summary

SELECT

    YEAR(STR_TO_DATE(`Order Date`,'%m/%d/%Y')) AS Order_Year,

    MONTH(STR_TO_DATE(`Order Date`,'%m/%d/%Y')) AS Order_Month,

    COUNT(*) AS Total_Orders,

    ROUND(SUM(Sales),2) AS Total_Sales

FROM `sample - superstore`

GROUP BY
    YEAR(STR_TO_DATE(`Order Date`,'%m/%d/%Y')),
    MONTH(STR_TO_DATE(`Order Date`,'%m/%d/%Y'))

ORDER BY
    Order_Year,
    Order_Month;


-- 8. Use CTE and rank regions by total sales

WITH RegionSummary AS
(
    SELECT
        Region,
        SUM(Sales) AS Total_Sales
    FROM `sample - superstore`
    GROUP BY Region
)

SELECT

    Region,
    Total_Sales,

    RANK() OVER
    (
        ORDER BY Total_Sales DESC
    ) AS Region_Rank

FROM RegionSummary;