-- Q1. Which product categories generate the highest revenue?
SELECT
    "Category",
    SUM("Amount") AS total_revenue
FROM amazon_sales
WHERE "Status" <> 'Cancelled'
AND "Amount" IS NOT NULL
GROUP BY "Category"
ORDER BY total_revenue DESC;

-- Q2. Which states and cities contribute the most to total sales?
SELECT
    "ship-state",
    SUM("Amount") AS total_sales
FROM amazon_sales
WHERE "Status" <> 'Cancelled'
AND "Amount" IS NOT NULL
GROUP BY "ship-state"
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    "ship-city",
    SUM("Amount") AS total_sales
FROM amazon_sales
WHERE "Status" <> 'Cancelled'
AND "Amount" IS NOT NULL
GROUP BY "ship-city"
ORDER BY total_sales DESC
LIMIT 10;

-- Q3. What is the order cancellation rate, and which factors contribute to cancellations?
SELECT
    COUNT(DISTINCT "Order ID") AS total_orders,

    COUNT(DISTINCT CASE
        WHEN "Status" = 'Cancelled'
        THEN "Order ID"
    END) AS cancelled_orders,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN "Status" = 'Cancelled'
            THEN "Order ID"
        END) * 100.0
        / NULLIF(COUNT(DISTINCT "Order ID"), 0),
        2
    ) AS cancellation_rate

FROM amazon_sales;

-- Q4. Which product sizes have the highest order quantities?
SELECT
    "Category",
    COUNT(*) AS cancelled_records
FROM amazon_sales
WHERE "Status" = 'Cancelled'
GROUP BY "Category"
ORDER BY cancelled_records DESC;

-- Q5. How do monthly sales trends chnage over the reporting period?
SELECT
    DATE_TRUNC('month', "Date") AS sales_month,

    SUM("Amount") AS monthly_revenue

FROM amazon_sales

WHERE "Status" <> 'Cancelled'
AND "Amount" IS NOT NULL

GROUP BY DATE_TRUNC('month', "Date")

ORDER BY sales_month;


