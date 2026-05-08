CREATE TABLE IF NOT EXISTS customers (
	customer_id VARCHAR(32) PRIMARY KEY,
	customer_unique_id VARCHAR(32),
	customer_zip_code_prefix CHAR(5),
	customer_city VARCHAR(100),
	customer_state CHAR(2)
);

CREATE TABLE IF NOT EXISTS products (
	product_id VARCHAR(32) PRIMARY KEY,
	product_category_name VARCHAR(100),
	product_name_lenght INT,
	product_description_lenght INT,
	product_photos_qty INT,
	product_weight_g INT,
	product_length_cm INT,
	product_height_cm INT,
	product_width_cm INT
);

CREATE TABLE IF NOT EXISTS orders (
	order_id VARCHAR(32) PRIMARY KEY,
	customer_id VARCHAR(32),
	order_status VARCHAR(20),
	order_purchase_timestamp TIMESTAMP,
	order_approved_at TIMESTAMP,
	order_delivered_carrier_date TIMESTAMP,
	order_delivered_customer_date TIMESTAMP,
	order_estimated_delivery_date TIMESTAMP,
	FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS sellers (
	seller_id VARCHAR(32) PRIMARY KEY,
	seller_zip_code_prefix VARCHAR(5),
	seller_city VARCHAR(100),
	seller_state VARCHAR(2)
);

CREATE TABLE IF NOT EXISTS order_items (
	order_id VARCHAR(32),
	order_item_id INT,
	product_id VARCHAR(32),
	seller_id VARCHAR(32),
	shipping_limit_date TIMESTAMP,
	price NUMERIC(10,2),
	freight_value NUMERIC(10,2),
	PRIMARY KEY (order_id, order_item_id),
	FOREIGN KEY (order_id) REFERENCES orders(order_id),
	FOREIGN KEY (product_id) REFERENCES products(product_id),
	FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

CREATE TABLE IF NOT EXISTS geolocation_datasets (
	geolocation_zip_code_prefix VARCHAR(5),
	geolocation_lat DOUBLE PRECISION,
	geolocation_lng DOUBLE PRECISION,
	geolocation_city VARCHAR(100),
	geolocation_state CHAR(2)
);

CREATE TABLE IF NOT EXISTS order_payments (
	order_id VARCHAR(32),
	payment_sequential INT,
	payment_type VARCHAR(20),
	payment_installments INT,
	payment_value NUMERIC(10,2),
	PRIMARY KEY (order_id, payment_sequential),
	FOREIGN KEY (order_id) REFERENCES orders(order_id) 
);

CREATE TABLE IF NOT EXISTS order_reviews (
	review_id VARCHAR(32),
	order_id VARCHAR(32),
	review_score INT,
	review_comment_title TEXT,
	review_comment_message TEXT,
	review_creation_date TIMESTAMP,
	review_answer_timestamp TIMESTAMP,
	PRIMARY KEY (review_id, order_id),
	FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE IF NOT EXISTS translations(
	product_category_name VARCHAR(100) PRIMARY KEY,
	product_category_name_english VARCHAR(100)
);




SELECT 
    (SELECT COUNT(*) FROM customers) AS total_clientes,
    (SELECT COUNT(*) FROM orders) AS total_pedidos,
    (SELECT COUNT(*) FROM order_items) AS total_itens_vendidos;
	