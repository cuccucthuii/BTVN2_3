CREATE SCHEMA sales;

CREATE TABLE sales.Customers (
     customer_id SERIAL PRIMARY KEY,
     first_name VARCHAR(50) NOT NULL,
     last_name VARCHAR(50) NOT NULL,
     email VARCHAR(100) UNIQUE NOT NULL,
     phone VARCHAR(20)
);

CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE sales.Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES sales.Customers(customer_id),
    order_date DATE NOT NULL
);

CREATE TABLE sales.OrderItems (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES sales.Orders(order_id),
    product_id INT NOT NULL REFERENCES sales.Products(product_id),
    quantity INT NOT NULL CHECK (quantity >= 1)
);


SELECT schema_name
FROM information_schema.schemata;


SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'sales';

SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_schema = 'sales' AND table_name = 'products';

