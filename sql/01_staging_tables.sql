CREATE DATABASE olist;
USE olist;
SHOW TABLES;
SHOW GLOBAL VARIABLES LIKE 'local_infile';

CREATE TABLE stg_customers (customer_id VARCHAR(50), customer_unique_id
VARCHAR(50), customer_zip_code_prefix VARCHAR(10), customer_city
VARCHAR(100), customer_state VARCHAR(10));

LOAD DATA LOCAL INFILE 'C:/olist/olist_customers_dataset.csv'
INTO TABLE stg_customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
);

CREATE TABLE stg_sellers (seller_id VARCHAR(50), seller_zip_code_prefix
VARCHAR(10), seller_city VARCHAR(100), seller_state VARCHAR(10));

LOAD DATA LOCAL INFILE 'C:/olist/olist_sellers_dataset.csv'
INTO TABLE stg_sellers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
);

CREATE TABLE stg_products (product_id VARCHAR(50), product_category_name
VARCHAR(100), product_name_lenght VARCHAR(20), product_description_lenght
VARCHAR(20), product_photos_qty VARCHAR(20), product_weight_g VARCHAR(20),
product_length_cm VARCHAR(20), product_height_cm VARCHAR(20),
product_width_cm VARCHAR(20));

LOAD DATA LOCAL INFILE 'C:/olist/olist_products_dataset.csv'
INTO TABLE stg_products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    product_id,
    product_category_name,
    product_name_lenght,
    product_description_lenght,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
);

CREATE TABLE stg_category_translation (product_category_name VARCHAR(100),
product_category_name_english VARCHAR(100));

LOAD DATA LOCAL INFILE 'C:/olist/product_category_name_translation.csv'
INTO TABLE stg_category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    product_category_name,
    product_category_name_english
);

CREATE TABLE stg_orders (order_id VARCHAR(50), customer_id VARCHAR(50),
order_status VARCHAR(30), order_purchase_timestamp VARCHAR(30),
order_approved_at VARCHAR(30), order_delivered_carrier_date VARCHAR(30),
order_delivered_customer_date VARCHAR(30), order_estimated_delivery_date
VARCHAR(30));

LOAD DATA LOCAL INFILE 'C:/olist/olist_orders_dataset.csv'
INTO TABLE stg_orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
);

CREATE TABLE stg_order_items (order_id VARCHAR(50), order_item_id
VARCHAR(10), product_id VARCHAR(50), seller_id VARCHAR(50),
shipping_limit_date VARCHAR(30), price VARCHAR(20), freight_value
VARCHAR(20));

LOAD DATA LOCAL INFILE 'C:/olist/olist_order_items_dataset.csv'
INTO TABLE stg_order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
);

CREATE TABLE stg_order_payments (order_id VARCHAR(50), payment_sequential
VARCHAR(10), payment_type VARCHAR(30), payment_installments VARCHAR(10),
payment_value VARCHAR(20));

LOAD DATA LOCAL INFILE 'C:/olist/olist_order_payments_dataset.csv'
INTO TABLE stg_order_payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
);

CREATE TABLE stg_order_reviews (review_id VARCHAR(50), order_id VARCHAR(50),
review_score VARCHAR(10), review_comment_title TEXT, review_comment_message
TEXT, review_creation_date VARCHAR(30), review_answer_timestamp VARCHAR(30));

LOAD DATA LOCAL INFILE 'C:/olist/olist_order_reviews_dataset.csv'
INTO TABLE stg_order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
);

SELECT COUNT(*) FROM stg_sellers;
SELECT COUNT(*) FROM stg_products;
SELECT COUNT(*) FROM stg_category_translation;
SELECT COUNT(*) FROM stg_orders;
SELECT COUNT(*) FROM stg_order_items;
SELECT COUNT(*) FROM stg_order_payments;
SELECT COUNT(*) FROM stg_order_reviews;


