-- =====================================================
-- PROJECT: RETAIL SALES & MARKETING PERFORMANCE ANALYTICS
-- DATABASE: PostgreSQL
-- ANALYSIS: SQL Business Analysis
-- =====================================================

-- SECTION 1: DATABASE SETUP AND DATA VALIDATION

CREATE TABLE retail_sales (
    order_id VARCHAR(30),
    order_date DATE,
    order_time TIME,
    order_status VARCHAR(30),
    sales_channel VARCHAR(50),
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    customer_age INT,
    gender VARCHAR(30),
    customer_segment VARCHAR(50),
    customer_type VARCHAR(30),
    customer_city VARCHAR(100),
    customer_state VARCHAR(100),
    customer_country VARCHAR(100),
    region VARCHAR(30),
    customer_postal_code VARCHAR(30),
    payment_method VARCHAR(50),
    payment_status VARCHAR(30),
    currency VARCHAR(10),
    shipping_method VARCHAR(50),
    warehouse VARCHAR(100),
    delivery_days INT,
    estimated_delivery_days INT,
    delivery_status VARCHAR(50),
    return_status VARCHAR(50),
    return_reason VARCHAR(100),
    customer_rating DECIMAL(4,2),
    review_sentiment VARCHAR(30),
    customer_review TEXT,
    marketing_channel VARCHAR(50),
    campaign_name VARCHAR(255),
    coupon_code VARCHAR(100),
    loyalty_points_earned INT,
    loyalty_points_redeemed INT,
    quantity INT,
    gross_sales NUMERIC(15,2),
    discount_amount NUMERIC(15,2),
    tax_amount NUMERIC(15,2),
    shipping_cost NUMERIC(15,2),
    net_sales NUMERIC(15,2),
    product_cost NUMERIC(15,2),
    profit NUMERIC(15,2),
    profit_margin_percentage NUMERIC(10,4),
    customer_lifetime_value NUMERIC(15,2),
    is_repeat_customer BOOLEAN,
    customer_order_count INT,
    discount_percentage NUMERIC(10,4),
    discount_category VARCHAR(30)
);

SELECT * FROM retail_sales;
SELECT version();
SELECT COUNT(*) 
FROM retail_sales;

SELECT * 
FROM retail_sales
LIMIT 10;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM retail_sales;

SELECT
    COUNT(*) - COUNT(delivery_days) AS missing_delivery_days,
    COUNT(*) - COUNT(customer_rating) AS missing_ratings,
    COUNT(*) - COUNT(campaign_name) AS missing_campaigns,
    COUNT(*) - COUNT(coupon_code) AS missing_coupons,
    COUNT(*) - COUNT(return_reason) AS missing_return_reasons,
    COUNT(*) - COUNT(customer_review) AS missing_reviews
FROM retail_sales;

-- =====================================================
-- SECTION 2: SALES AND FINANCIAL PERFORMANCE
-- =====================================================

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    sales_channel,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY sales_channel
ORDER BY total_orders DESC;

SELECT
    currency,
    sales_channel,
    SUM(net_sales) AS total_sales
FROM retail_sales
GROUP BY currency, sales_channel
ORDER BY currency, total_sales DESC;

SELECT
    currency,
    sales_channel,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY currency, sales_channel
ORDER BY currency, total_profit DESC;


SELECT
    currency,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(profit) / NULLIF(SUM(net_sales), 0) * 100 AS overall_profit_margin,
    AVG(net_sales) AS average_order_value
FROM retail_sales
GROUP BY currency
ORDER BY currency;

SELECT
    currency,
    order_status,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY currency, order_status
ORDER BY currency, total_orders DESC;

SELECT
    CASE
        WHEN profit > 0 THEN 'Profitable'
        WHEN profit = 0 THEN 'Break-even'
        ELSE 'Loss-making'
    END AS profit_category,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY
    CASE
        WHEN profit > 0 THEN 'Profitable'
        WHEN profit = 0 THEN 'Break-even'
        ELSE 'Loss-making'
    END
ORDER BY total_orders DESC;

SELECT
    currency,
    sales_channel,
    COUNT(*) AS loss_making_orders,
    SUM(profit) AS total_loss
FROM retail_sales
WHERE profit < 0
GROUP BY currency, sales_channel
ORDER BY currency, total_loss ASC;

-- =====================================================
-- SECTION 3: CUSTOMER AND MARKETING ANALYSIS
-- =====================================================
SELECT
    currency,
    customer_segment,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(profit) AS average_profit_per_order
FROM retail_sales
GROUP BY currency, customer_segment
ORDER BY currency, total_profit DESC;

SELECT
    currency,
    is_repeat_customer,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(profit) AS average_profit_per_order
FROM retail_sales
GROUP BY currency, is_repeat_customer
ORDER BY currency, total_profit DESC;

SELECT
    currency,
    marketing_channel,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY currency, marketing_channel
ORDER BY currency, total_sales DESC;

SELECT
    currency,
    marketing_channel,
    customer_segment,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY
    currency,
    marketing_channel,
    customer_segment
ORDER BY
    currency,
    total_sales DESC;

-- =====================================================
-- SECTION 4: DISCOUNT AND PROFITABILITY ANALYSIS
-- =====================================================
SELECT
    currency,
    discount_category,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(profit) AS average_profit_per_order
FROM retail_sales
GROUP BY currency, discount_category
ORDER BY currency, total_profit DESC;

SELECT
    currency,
    discount_category,
    COUNT(*) AS loss_making_orders,
    SUM(profit) AS total_loss,
    AVG(profit) AS average_loss_per_order
FROM retail_sales
WHERE profit < 0
GROUP BY currency, discount_category
ORDER BY currency, total_loss ASC;

-- =====================================================
-- SECTION 5: REGIONAL AND TIME-SERIES ANALYSIS
-- =====================================================
SELECT
    currency,
    region,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(profit) AS average_profit_per_order
FROM retail_sales
GROUP BY currency, region
ORDER BY currency, total_sales DESC;

SELECT
    currency,
    region,
    SUM(profit) AS total_profit,
    RANK() OVER (
        PARTITION BY currency
        ORDER BY SUM(profit) DESC
    ) AS profit_rank
FROM retail_sales
GROUP BY currency, region
ORDER BY currency, profit_rank;

SELECT
    currency,
    DATE_TRUNC('month', order_date) AS sales_month,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit
FROM retail_sales
GROUP BY
    currency,
    DATE_TRUNC('month', order_date)
ORDER BY
    currency,
    sales_month;

SELECT
    currency,
    EXTRACT(YEAR FROM order_date) AS sales_year,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(profit) AS average_profit_per_order
FROM retail_sales
GROUP BY
    currency,
    EXTRACT(YEAR FROM order_date)
ORDER BY
    currency,
    sales_year;

WITH yearly_sales AS (
    SELECT
        currency,
        EXTRACT(YEAR FROM order_date) AS sales_year,
        SUM(net_sales) AS total_sales
    FROM retail_sales
    GROUP BY
        currency,
        EXTRACT(YEAR FROM order_date)
),
sales_growth AS (
    SELECT
        currency,
        sales_year,
        total_sales,
        LAG(total_sales) OVER (
            PARTITION BY currency
            ORDER BY sales_year
        ) AS previous_year_sales
    FROM yearly_sales
)
SELECT
    currency,
    sales_year,
    total_sales,
    previous_year_sales,
    ROUND(
        (total_sales - previous_year_sales)
        / NULLIF(previous_year_sales, 0) * 100,
        2
    ) AS yoy_growth_percentage
FROM sales_growth
ORDER BY currency, sales_year;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;


CREATE TABLE order_items (
    order_id VARCHAR(50),
    product_id VARCHAR(50),
    quantity INTEGER,
    unit_price NUMERIC(12,2),
    discount_percentage NUMERIC(8,2),
    discount_amount NUMERIC(12,2),
    gross_sales NUMERIC(12,2),
    tax_amount NUMERIC(12,2),
    shipping_cost NUMERIC(12,2),
    net_sales NUMERIC(12,2),
    product_cost NUMERIC(12,2),
    profit NUMERIC(12,2)
);

SELECT * FROM order_items;

SELECT COUNT(*)
FROM order_items;

CREATE TABLE product_catalog (
    product_id VARCHAR(50),
    product_name VARCHAR(255),
    product_category VARCHAR(100),
    product_subcategory VARCHAR(100),
    brand VARCHAR(100),
    supplier VARCHAR(150),
    unit_price NUMERIC(12,2),
    product_cost NUMERIC(12,2),
    product_rating NUMERIC(4,2)
);

select * from product_catalog;
select count(*)from product_catalog;

SELECT
    COUNT(*) AS total_order_items,
    COUNT(p.product_id) AS matched_products
FROM order_items o
LEFT JOIN product_catalog p
    ON o.product_id = p.product_id;

-- =====================================================
-- SECTION 6: PRODUCT PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    r.currency,
    p.product_category,
    COUNT(*) AS total_order_items,
    SUM(o.net_sales) AS total_sales,
    SUM(o.profit) AS total_profit,
    SUM(o.quantity) AS total_quantity_sold
FROM order_items o
INNER JOIN product_catalog p
    ON o.product_id = p.product_id
INNER JOIN retail_sales r
    ON o.order_id = r.order_id
GROUP BY
    r.currency,
    p.product_category
ORDER BY
    r.currency,
    total_sales DESC;


WITH product_sales AS (
    SELECT
        r.currency,
        p.product_id,
        p.product_name,
        p.product_category,
        SUM(o.net_sales) AS total_sales,
        SUM(o.profit) AS total_profit
    FROM order_items o
    INNER JOIN product_catalog p
        ON o.product_id = p.product_id
    INNER JOIN retail_sales r
        ON o.order_id = r.order_id
    GROUP BY
        r.currency,
        p.product_id,
        p.product_name,
        p.product_category
),
ranked_products AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY currency
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM product_sales
)
SELECT *
FROM ranked_products
WHERE sales_rank <= 10
ORDER BY currency, sales_rank;


WITH product_profit AS (
    SELECT
        r.currency,
        p.product_id,
        p.product_name,
        p.product_category,
        SUM(o.net_sales) AS total_sales,
        SUM(o.profit) AS total_profit
    FROM order_items o
    INNER JOIN product_catalog p
        ON o.product_id = p.product_id
    INNER JOIN retail_sales r
        ON o.order_id = r.order_id
    GROUP BY
        r.currency,
        p.product_id,
        p.product_name,
        p.product_category
),
ranked_products AS (
    SELECT *,
        RANK() OVER (
            PARTITION BY currency
            ORDER BY total_profit DESC
        ) AS profit_rank
    FROM product_profit
)
SELECT *
FROM ranked_products
WHERE profit_rank <= 10
ORDER BY currency, profit_rank;






CREATE TABLE customer_master (
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    customer_age INTEGER,
    gender VARCHAR(30),
    customer_segment VARCHAR(50),
    customer_city VARCHAR(100),
    customer_state VARCHAR(100),
    customer_country VARCHAR(100),
    region VARCHAR(50),
    customer_postal_code VARCHAR(30),
    customer_acquisition_cost NUMERIC(12,2)
);

select * from customer_master;
select count(*) from customer_master;

SELECT
    COUNT(*) AS total_orders,
    COUNT(c.customer_id) AS matched_customers
FROM retail_sales r
LEFT JOIN customer_master c
    ON r.customer_id = c.customer_id;


SELECT
    r.currency,
    c.customer_segment,
    COUNT(*) AS total_orders,
    SUM(r.net_sales) AS total_sales,
    SUM(r.profit) AS total_profit,
    AVG(r.profit) AS average_profit_per_order
FROM retail_sales r
INNER JOIN customer_master c
    ON r.customer_id = c.customer_id
GROUP BY
    r.currency,
    c.customer_segment
ORDER BY
    r.currency,
    total_profit DESC;

-- =====================================================
-- SECTION 7: ADVANCED SQL ANALYSIS
-- =====================================================

WITH customer_sales AS (
    SELECT
        currency,
        customer_id,
        COUNT(*) AS total_orders,
        SUM(net_sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM retail_sales
    GROUP BY currency, customer_id
)
SELECT
    s.currency,
    c.customer_id,
    c.customer_segment,
    c.customer_acquisition_cost,
    COALESCE(s.total_orders, 0) AS total_orders,
    COALESCE(s.total_sales, 0) AS total_sales,
    COALESCE(s.total_profit, 0) AS total_profit
FROM customer_master c
LEFT JOIN customer_sales s
    ON c.customer_id = s.customer_id
ORDER BY s.currency, total_sales DESC;




SELECT
    currency,
    AVG(customer_total_sales) AS average_customer_sales
FROM (
    SELECT
        currency,
        customer_id,
        SUM(net_sales) AS customer_total_sales
    FROM retail_sales
    GROUP BY currency, customer_id
) AS customer_summary
GROUP BY currency
ORDER BY currency;


-- =====================================================
-- SECTION 8: FINAL EXECUTIVE KPI SUMMARY
-- =====================================================
SELECT
    currency,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(net_sales), 0) * 100,
        2
    ) AS overall_profit_margin,
    ROUND(AVG(net_sales), 2) AS average_order_value,
    COUNT(*) FILTER (
        WHERE profit < 0
    ) AS loss_making_orders,
    ROUND(
        COUNT(*) FILTER (WHERE profit < 0) * 100.0
        / COUNT(*),
        2
    ) AS loss_order_percentage
FROM retail_sales
GROUP BY currency
ORDER BY currency;

SELECT
    currency,
    DATE_TRUNC('month', order_date)::DATE AS month,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        AVG((profit / NULLIF(net_sales, 0)) * 100),
        2
    ) AS average_profit_margin
FROM retail_sales
GROUP BY currency, DATE_TRUNC('month', order_date)
ORDER BY currency, month;

SELECT
    currency,
    EXTRACT(YEAR FROM order_date) AS year,
    COUNT(*) AS total_orders,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        AVG((profit / NULLIF(net_sales, 0)) * 100),
        2
    ) AS average_profit_margin
FROM retail_sales
GROUP BY currency, EXTRACT(YEAR FROM order_date)
ORDER BY currency, year;


WITH yearly_sales AS (
    SELECT
        currency,
        EXTRACT(YEAR FROM order_date) AS year,
        SUM(net_sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM retail_sales
    GROUP BY currency, EXTRACT(YEAR FROM order_date)
),
yoy_analysis AS (
    SELECT
        currency,
        year,
        total_sales,
        total_profit,
        LAG(total_sales) OVER (
            PARTITION BY currency
            ORDER BY year
        ) AS previous_year_sales
    FROM yearly_sales
)
SELECT
    currency,
    year,
    total_sales,
    previous_year_sales,
    ROUND(
        ((total_sales - previous_year_sales)
        / NULLIF(previous_year_sales, 0)) * 100,
        2
    ) AS yoy_growth_percentage,
    total_profit
FROM yoy_analysis
ORDER BY currency, year;


SELECT
    p.category,
    r.currency,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.quantity) AS total_quantity_sold,
    SUM(o.net_sales) AS total_sales,
    SUM(o.profit) AS total_profit
FROM order_items o
JOIN product_catalog p
    ON o.product_id = p.product_id
JOIN retail_sales r
    ON o.order_id = r.order_id
GROUP BY p.category, r.currency
ORDER BY r.currency, total_sales DESC;

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'product_catalog'
ORDER BY ordinal_position;


SELECT
    p.product_category,
    r.currency,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.quantity) AS total_quantity_sold,
    SUM(o.net_sales) AS total_sales,
    SUM(o.profit) AS total_profit
FROM order_items o
JOIN product_catalog p
    ON o.product_id = p.product_id
JOIN retail_sales r
    ON o.order_id = r.order_id
GROUP BY p.product_category, r.currency
ORDER BY r.currency, total_sales DESC;


WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        r.currency,
        SUM(o.net_sales) AS total_sales
    FROM order_items o
    JOIN product_catalog p
        ON o.product_id = p.product_id
    JOIN retail_sales r
        ON o.order_id = r.order_id
    GROUP BY
        p.product_id,
        p.product_name,
        r.currency
),
ranked_products AS (
    SELECT
        *,
        RANK() OVER (
            PARTITION BY currency
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM product_sales
)
SELECT *
FROM ranked_products
WHERE sales_rank <= 10
ORDER BY currency, sales_rank;


WITH product_profit AS (
    SELECT
        p.product_id,
        p.product_name,
        r.currency,
        SUM(o.profit) AS total_profit
    FROM order_items o
    JOIN product_catalog p
        ON o.product_id = p.product_id
    JOIN retail_sales r
        ON o.order_id = r.order_id
    GROUP BY
        p.product_id,
        p.product_name,
        r.currency
),
ranked_products AS (
    SELECT
        *,
        RANK() OVER (
            PARTITION BY currency
            ORDER BY total_profit DESC
        ) AS profit_rank
    FROM product_profit
)
SELECT *
FROM ranked_products
WHERE profit_rank <= 10
ORDER BY currency, profit_rank;


SELECT
    cm.customer_segment,
    r.currency,
    COUNT(DISTINCT r.customer_id) AS total_customers,
    COUNT(r.order_id) AS total_orders,
    SUM(r.net_sales) AS total_sales,
    SUM(r.profit) AS total_profit
FROM retail_sales r
JOIN customer_master cm
    ON r.customer_id = cm.customer_id
GROUP BY cm.customer_segment, r.currency
ORDER BY r.currency, total_sales DESC;



WITH customer_sales AS (
    SELECT
        customer_id,
        currency,
        COUNT(order_id) AS total_orders,
        SUM(net_sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM retail_sales
    GROUP BY customer_id, currency
)
SELECT
    cm.customer_id,
    cm.customer_segment,
    cs.currency,
    COALESCE(cs.total_orders, 0) AS total_orders,
    COALESCE(cs.total_sales, 0) AS total_sales,
    COALESCE(cs.total_profit, 0) AS total_profit
FROM customer_master cm
LEFT JOIN customer_sales cs
    ON cm.customer_id = cs.customer_id
ORDER BY cs.currency, total_sales DESC;



SELECT
    currency,
    ROUND(AVG(customer_total_sales), 2) AS average_customer_sales
FROM (
    SELECT
        customer_id,
        currency,
        SUM(net_sales) AS customer_total_sales
    FROM retail_sales
    GROUP BY customer_id, currency
) AS customer_sales
GROUP BY currency
ORDER BY currency;



SELECT
    currency,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(net_sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(net_sales), 0) * 100,
        2
    ) AS overall_profit_margin,
    ROUND(
        SUM(net_sales) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value,
    COUNT(*) FILTER (WHERE order_status = 'Completed') AS completed_orders,
    COUNT(*) FILTER (WHERE order_status = 'Returned') AS returned_orders,
    COUNT(*) FILTER (WHERE order_status = 'Cancelled') AS cancelled_orders,
    COUNT(*) FILTER (WHERE order_status = 'Pending') AS pending_orders
FROM retail_sales
GROUP BY currency
ORDER BY currency;