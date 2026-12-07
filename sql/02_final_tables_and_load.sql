CREATE TABLE customers (
customer_id VARCHAR(50) PRIMARY KEY, customer_unique_id VARCHAR(50) NOT
NULL,
zip_prefix VARCHAR(10), city VARCHAR(100), state CHAR(2), INDEX idx_unique
(customer_unique_id));

CREATE TABLE sellers (seller_id VARCHAR(50) PRIMARY KEY, zip_prefix
VARCHAR(10), city VARCHAR(100), state CHAR(2));

CREATE TABLE category_translation (category_pt VARCHAR(100) PRIMARY KEY,
category_en VARCHAR(100));

CREATE TABLE products (
product_id VARCHAR(50) PRIMARY KEY, category_pt VARCHAR(100), photos_qty
INT,
weight_g INT, length_cm INT, height_cm INT, width_cm INT);

CREATE TABLE orders (
order_id VARCHAR(50) PRIMARY KEY, customer_id VARCHAR(50) NOT NULL,
order_status VARCHAR(20),
purchase_ts DATETIME, approved_ts DATETIME NULL, carrier_ts DATETIME NULL,
delivered_ts DATETIME NULL, estimated_ts DATETIME,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
INDEX idx_purchase (purchase_ts), INDEX idx_status (order_status));

CREATE TABLE order_items (
order_id VARCHAR(50) NOT NULL, item_no INT NOT NULL, product_id VARCHAR(50)
NOT NULL, seller_id VARCHAR(50) NOT NULL,
shipping_limit_ts DATETIME, price DECIMAL(10,2), freight DECIMAL(10,2),
PRIMARY KEY (order_id, item_no),
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (product_id) REFERENCES products(product_id),
FOREIGN KEY (seller_id) REFERENCES sellers(seller_id));

CREATE TABLE order_payments (
order_id VARCHAR(50) NOT NULL, payment_seq INT NOT NULL, payment_type
VARCHAR(30), installments INT, payment_value DECIMAL(10,2),
PRIMARY KEY (order_id, payment_seq), FOREIGN KEY (order_id) REFERENCES
orders(order_id));

CREATE TABLE order_reviews (
review_pk INT AUTO_INCREMENT PRIMARY KEY, review_id VARCHAR(50), order_id
VARCHAR(50) NOT NULL, review_score TINYINT,
review_title TEXT, review_message TEXT, created_ts DATETIME, answered_ts
DATETIME,
FOREIGN KEY (order_id) REFERENCES orders(order_id), INDEX idx_review_order
(order_id));


INSERT INTO customers SELECT customer_id, customer_unique_id,
customer_zip_code_prefix, customer_city, customer_state FROM stg_customers;

INSERT INTO sellers SELECT seller_id, seller_zip_code_prefix, seller_city,
seller_state FROM stg_sellers;
INSERT INTO category_translation SELECT product_category_name,
product_category_name_english FROM stg_category_translation;

INSERT INTO products
SELECT product_id, NULLIF(product_category_name, ''),
CAST(NULLIF(product_photos_qty, '') AS DECIMAL(10,0)),
CAST(NULLIF(product_weight_g, '') AS DECIMAL(10,0)),
CAST(NULLIF(product_length_cm, '') AS DECIMAL(10,0)),
CAST(NULLIF(product_height_cm, '') AS DECIMAL(10,0)),
CAST(NULLIF(product_width_cm, '') AS DECIMAL(10,0))
FROM stg_products;

INSERT INTO orders (
    order_id,
    customer_id,
    order_status,
    purchase_ts,
    approved_ts,
    carrier_ts,
    delivered_ts,
    estimated_ts
)
SELECT
    order_id,
    customer_id,
    order_status,
    STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(order_approved_at, ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(order_delivered_carrier_date, ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(order_delivered_customer_date, ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
FROM stg_orders;

INSERT INTO order_items
SELECT order_id, CAST(order_item_id AS UNSIGNED), product_id, seller_id,
CAST(shipping_limit_date AS DATETIME),
CAST(price AS DECIMAL(10,2)), CAST(freight_value AS DECIMAL(10,2))
FROM stg_order_items;

INSERT INTO order_payments
SELECT order_id, CAST(payment_sequential AS UNSIGNED), payment_type,
CAST(payment_installments AS UNSIGNED), CAST(payment_value AS DECIMAL(10,2))
FROM stg_order_payments;


INSERT INTO order_reviews (
    review_id,
    order_id,
    review_score,
    review_title,
    review_message,
    created_ts,
    answered_ts
)
SELECT
    review_id,
    order_id,
    CAST(review_score AS SIGNED),
    NULLIF(review_comment_title, ''),
    NULLIF(review_comment_message, ''),
    STR_TO_DATE(review_creation_date, '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(review_answer_timestamp, '%Y-%m-%d %H:%i:%s')
FROM stg_order_reviews;