CREATE TABLE sales_raw(
    order_id INT,
	order_date DATE,
	employee VARCHAR(50),
	city VARCHAR(50),
	product VARCHAR(50),
	category VARCHAR(50),
	quantity INT,
	unit_price NUMERIC(10,2),
	revenue NUMERIC(12,2),
	payment VARCHAR(30)
);

INSERT INTO sales_raw
(order_id, order_date, employee, city, product, category, quantity, unit_price, revenue, payment)
VALUES
(1, '2026-01-01', 'Rahul', 'Delhi', 'Laptop', 'Electronics', 2, 45000, 90000, 'Card'),
(2, '2026-01-02', 'Priya', 'Noida', 'Mouse', 'Accessories', 5, 500, 2500, 'UPI'),
(3, '2026-01-03', 'Aman', 'Delhi', 'Keyboard', 'Accessories', 3, 1200, 3600, 'Cash'),
(4, '2026-01-04', 'Neha', 'Gurgaon', 'Laptop', 'Electronics', 1, 50000, 50000, 'Card'),
(5, '2026-01-05', 'Rahul', 'Noida', 'Monitor', 'Electronics', 2, 12000, 24000, 'UPI'),
(6, '2026-01-06', 'Priya', 'Delhi', 'Mouse', 'Accessories', 4, 500, 2000, 'Cash'),
(7, '2026-01-07', 'Aman', 'Noida', 'Laptop', 'Electronics', 1, 45000, 45000, 'Card'),
(8, '2026-01-08', 'Neha', 'Gurgaon', 'Keyboard', 'Accessories', 2, 1200, 2400, 'UPI'),
(9, '2026-01-09', 'Rahul', 'Delhi', 'Monitor', 'Electronics', 1, 12000, 12000, 'Cash'),
(10, '2026-01-10', 'Priya', 'Noida', 'Laptop', 'Electronics', 2, 45000, 90000, 'Card'),
(11, '2026-01-11', 'Aman', NULL, 'Mouse', 'Accessories', 3, 500, 1500, 'UPI'),
(12, '2026-01-12', 'Neha', 'Delhi', 'Monitor', 'Electronics', 2, 12000, 24000, NULL),
(13, '2026-01-13', 'Rahul', 'Noida', 'Keyboard', 'Accessories', 3, 1200, 3600, 'Cash'),
(14, '2026-01-14', 'Priya', 'Gurgaon', 'Laptop', 'Electronics', 1, 45000, 45000, 'UPI'),
(15, '2026-01-15', 'Aman', 'Delhi', 'Mouse', 'Accessories', 5, 500, 2500, 'Card');

SELECT * FROM sales_raw;

SELECT count(*) AS total_records FROM sales_raw;

SELECT
COUNT(*) FILTER (WHERE city IS NULL) AS missing_city,
COUNT(*) FILTER (WHERE payment IS NULL) AS missing_payment,
COUNT(*) FILTER (WHERE employee IS NULL) AS missing_employee
FROM sales_raw;

SELECT
    order_id,
    COUNT(*) AS occurrences
FROM sales_raw
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT
    order_id,
    order_date,
    employee,
    city,
    product,
    category,
    quantity,
    unit_price,
    revenue,
    payment,
    COUNT(*) AS occurrences
FROM sales_raw
GROUP BY
    order_id, order_date, employee, city, product,
    category, quantity, unit_price, revenue, payment
HAVING COUNT(*) > 1;

SELECT *
FROM sales_raw
WHERE city IS NULL;

SELECT *
FROM sales_raw
WHERE payment IS NULL;

UPDATE sales_raw
SET city = 'Gurgaon'
WHERE order_id = 11;

SELECT TRIM(city)
FROM sales_raw;

SELECT UPPER(city)
FROM sales_raw;

SELECT LOWER(city)
FROM sales_raw;

UPDATE sales_raw
SET city = INITCAP(LOWER(TRIM(city)));

SELECT DISTINCT city
FROM sales_raw;

CREATE TABLE sales_cleaned AS
SELECT *
FROM sales_raw;

SELECT COUNT(*) AS total_records
FROM sales_cleaned;

SELECT
    COUNT(*) FILTER (WHERE city IS NULL) AS missing_city,
    COUNT(*) FILTER (WHERE payment IS NULL) AS missing_payment,
    COUNT(*) FILTER (WHERE employee IS NULL) AS missing_employee
FROM sales_cleaned;

SELECT *
FROM sales_cleaned
WHERE city IS NULL
   OR payment IS NULL;

SELECT
    order_id,
    quantity,
    unit_price,
    revenue,
    quantity * unit_price AS calculated_revenue
FROM sales_cleaned
WHERE revenue IS DISTINCT FROM quantity * unit_price;

UPDATE sales_cleaned
SET
    employee = TRIM(employee),
    city = TRIM(city),
    product = TRIM(product),
    category = TRIM(category),
    payment = TRIM(payment);

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_order_ids,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_ids
FROM sales_cleaned;

ALTER TABLE sales_cleaned
ADD CONSTRAINT sales_cleaned_pk PRIMARY KEY (order_id);

SELECT
    SUM(revenue) AS total_revenue,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(revenue), 2) AS average_order_value
FROM sales_cleaned;

SELECT
    city,
    SUM(revenue) AS total_revenue,
    COUNT(order_id) AS total_orders
FROM sales_cleaned
GROUP BY city
ORDER BY total_revenue DESC;

SELECT
    product,
    SUM(quantity) AS total_quantity_sold,
    SUM(revenue) AS total_revenue
FROM sales_cleaned
GROUP BY product
ORDER BY total_revenue DESC;

SELECT
    employee,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_quantity_sold,
    SUM(revenue) AS total_revenue
FROM sales_cleaned
GROUP BY employee
ORDER BY total_revenue DESC;

SELECT
    category,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(revenue) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_revenue
FROM sales_cleaned
GROUP BY category
ORDER BY total_revenue DESC;

SELECT
    payment,
    COUNT(order_id) AS total_orders,
    SUM(revenue) AS total_revenue
FROM sales_cleaned
GROUP BY payment
ORDER BY total_revenue DESC NULLS LAST;

SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    SUM(revenue) AS total_revenue,
    COUNT(order_id) AS total_orders
FROM sales_cleaned
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;

SELECT
    order_id,
    product,
    revenue,
    CASE
        WHEN revenue >= 50000 THEN 'High Sales'
        WHEN revenue >= 10000 THEN 'Medium Sales'
        ELSE 'Low Sales'
    END AS sales_performance
FROM sales_cleaned
ORDER BY revenue DESC;

WITH city_sales AS (
    SELECT
        city,
        SUM(revenue) AS total_revenue
    FROM sales_cleaned
    GROUP BY city
)
SELECT
    city,
    total_revenue
FROM city_sales
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM city_sales
)
ORDER BY total_revenue DESC;

SELECT
    product,
    SUM(revenue) AS total_revenue,
    RANK() OVER (ORDER BY SUM(revenue) DESC) AS product_rank
FROM sales_cleaned
GROUP BY product;

SELECT
    employee,
    SUM(revenue) AS total_revenue,
    DENSE_RANK() OVER (ORDER BY SUM(revenue) DESC) AS employee_rank
FROM sales_cleaned
GROUP BY employee;

SELECT
    category,
    product,
    SUM(revenue) AS total_revenue,
    ROW_NUMBER() OVER (
        PARTITION BY category
        ORDER BY SUM(revenue) DESC
    ) AS row_num
FROM sales_cleaned
GROUP BY category, product;

CREATE VIEW city_sales_summary AS
SELECT
    city,
    COUNT(order_id) AS total_orders,
    SUM(revenue) AS total_revenue
FROM sales_cleaned
GROUP BY city;

SELECT * FROM city_sales_summary;

CREATE INDEX idx_sales_cleaned_city
ON sales_cleaned(city);

SELECT
    product,
    SUM(revenue) AS total_revenue
FROM sales_cleaned
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 3;

SELECT
    order_id,
    employee,
    product,
    revenue
FROM sales_cleaned
WHERE revenue > (
    SELECT AVG(revenue)
    FROM sales_cleaned
)
ORDER BY revenue DESC;

SELECT
    city,
    product,
    SUM(revenue) AS total_revenue
FROM sales_cleaned
GROUP BY city, product
ORDER BY total_revenue DESC;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) FILTER (WHERE city IS NULL) AS missing_city,
    COUNT(*) FILTER (WHERE payment IS NULL) AS missing_payment
FROM sales_cleaned;