-- Order grain: one row per order, with customer, delivery, payment and review attributes
CREATE VIEW vw_orders AS
SELECT o.order_id, o.customer_id, c.customer_unique_id, c.state AS
customer_state, c.city AS customer_city,
o.order_status, o.purchase_ts, DATE(o.purchase_ts) AS purchase_date,
o.delivered_ts, o.estimated_ts,
CASE WHEN o.delivered_ts IS NULL THEN NULL ELSE
DATEDIFF(o.delivered_ts, o.purchase_ts) END AS delivery_days,
CASE WHEN o.delivered_ts IS NULL THEN NULL ELSE
DATEDIFF(o.delivered_ts, o.estimated_ts) END AS days_vs_estimate,
CASE WHEN o.delivered_ts IS NULL THEN NULL WHEN o.delivered_ts >
o.estimated_ts THEN 1 ELSE 0 END AS is_late,
COALESCE(it.items, 0) AS items, COALESCE(it.item_revenue, 0) AS
item_revenue, COALESCE(it.freight_total, 0) AS freight_total,
pay.payment_total, pay.main_payment_type, pay.max_installments,
rv.avg_review_score
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
LEFT JOIN (SELECT order_id, COUNT(*) AS items, SUM(price) AS item_revenue,
SUM(freight) AS freight_total FROM order_items GROUP BY order_id) it ON
it.order_id = o.order_id
LEFT JOIN (SELECT order_id, SUM(payment_value) AS payment_total,
MAX(installments) AS max_installments,
SUBSTRING_INDEX(GROUP_CONCAT(payment_type ORDER BY
payment_value DESC), ',', 1) AS main_payment_type
FROM order_payments GROUP BY order_id) pay ON pay.order_id =
o.order_id
LEFT JOIN (SELECT order_id, AVG(review_score) AS avg_review_score FROM
order_reviews GROUP BY order_id) rv ON rv.order_id = o.order_id;

-- Item grain: one row per item sold
CREATE VIEW vw_order_items AS
SELECT order_id, item_no, product_id, seller_id, price, freight FROM
order_items;

-- Product dimension with English category
CREATE VIEW vw_products AS
SELECT p.product_id, COALESCE(t.category_en, p.category_pt, 'unknown') AS
category, p.weight_g, p.photos_qty
FROM products p LEFT JOIN category_translation t ON t.category_pt =
p.category_pt;

-- Check: the order view must still have one row per order
SELECT COUNT(*) AS rows_in_view, COUNT(DISTINCT order_id) AS unique_orders
FROM vw_orders; -- both equal the number of orders
SELECT ROUND(SUM(item_revenue), 2) FROM vw_orders;
