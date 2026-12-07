-- Row counts of final tables
SELECT 'orders' AS tbl, COUNT(*) AS n FROM orders UNION ALL SELECT
'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'customers', COUNT(*) FROM customers UNION ALL SELECT
'products', COUNT(*) FROM products UNION ALL SELECT 'sellers', COUNT(*) FROM
sellers;

-- Date range of orders (which months are complete?)
SELECT MIN(purchase_ts) AS first_order, MAX(purchase_ts) AS last_order FROM
orders;
SELECT DATE_FORMAT(purchase_ts, '%Y-%m') AS ym, COUNT(*) AS orders FROM
orders GROUP BY ym ORDER BY ym;

-- Order status mix, and which statuses have no delivery date
SELECT order_status, COUNT(*) AS orders, SUM(delivered_ts IS NULL) AS
no_delivery_date FROM orders GROUP BY order_status ORDER BY orders DESC;

--  Anti-join: orders that have no items (what are they?)
SELECT o.order_status, COUNT(*) AS orders_without_items
FROM orders o LEFT JOIN order_items i ON i.order_id = o.order_id
WHERE i.order_id IS NULL GROUP BY o.order_status;

-- Impossible dates: delivered before purchase, or before the carrier picked it up
SELECT COUNT(*) AS bad_dates FROM orders
WHERE delivered_ts < purchase_ts OR (carrier_ts IS NOT NULL AND delivered_ts
< carrier_ts);

-- Price and freight sanity
SELECT MIN(price), MAX(price), ROUND(AVG(price), 2), MIN(freight),
MAX(freight) FROM order_items;

-- Products with no category, and categories missing from the translation table
SELECT COUNT(*) AS products_without_category FROM products WHERE category_pt
IS NULL;
SELECT DISTINCT p.category_pt FROM products p LEFT JOIN category_translation
t ON t.category_pt = p.category_pt
WHERE p.category_pt IS NOT NULL AND t.category_pt IS NULL;

-- Customers: one customer_id per order, but one person (customer_unique_id) can have several
SELECT COUNT(*) AS customer_ids, COUNT(DISTINCT customer_unique_id) AS
unique_people FROM customers;

--  Reviews: more than one review per order?
SELECT COUNT(*) AS orders_with_multiple_reviews FROM (SELECT order_id FROM
order_reviews GROUP BY order_id HAVING COUNT(*) > 1) x;




