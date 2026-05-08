COPY sellers(seller_id, seller_zip_code_prefix, seller_city, seller_state)
FROM '/tmp/dados_olist/olist_sellers_dataset.csv'
DELIMITER ','
CSV HEADER;

COPY products(product_id, product_category_name, product_name_lenght, product_description_lenght, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm)
FROM '/tmp/dados_olist/olist_products_dataset.csv'
DELIMITER ','
CSV HEADER;

COPY geolocation_datasets(geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city, geolocation_state)
FROM '/tmp/dados_olist/olist_geolocation_dataset.csv'
DELIMITER ','
CSV HEADER;

COPY translations(product_category_name, product_category_name_english)
FROM '/tmp/dados_olist/product_category_name_translation.csv'
DELIMITER ','
CSV HEADER;

COPY orders(order_id, customer_id, order_status, order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date)
FROM '/tmp/dados_olist/olist_orders_dataset.csv'
DELIMITER ','
CSV HEADER;

COPY order_items(order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, freight_value)
FROM '/tmp/dados_olist/olist_order_items_dataset.csv'
DELIMITER ','
CSV HEADER;

COPY order_payments(order_id, payment_sequential, payment_type, payment_installments, payment_value)
FROM '/tmp/dados_olist/olist_order_payments_dataset.csv'
DELIMITER ','
CSV HEADER;

COPY order_reviews(review_id, order_id, review_score, review_comment_title, review_comment_message, review_creation_date, review_answer_timestamp)
FROM '/tmp/dados_olist/olist_order_reviews_dataset.csv'
DELIMITER ','
CSV HEADER;