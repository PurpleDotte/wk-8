CREATE DATABASE CannibisShopDB;
USE CannibisShopDB;

CREATE TABLE products(
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 category_id VARCHAR(50),
 product_name VARCHAR(50),
 product_type VARCHAR(50),
 strain VARCHAR(50),
 THC_content VARCHAR(4),
 CBD_content VARCHAR(4),
 stock_quantity INT(9)
);
 
CREATE TABLE categories(
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(50) NOT NULL,
  description VARCHAR(100)
 );
 
CREATE TABLE customers(
   customer_id INT AUTO_INCREMENT PRIMARY KEY,
   first_name VARCHAR(50) NOT NULL,
   last_name VARCHAR(50),
   email VARCHAR(50),
   date_of_birth DATE NOT NULL,
   license_number VARCHAR(50)
);

CREATE TABLE orders(
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT, 
  order_date DATE NOT NULL,
  total_price INT,
  order_status VARCHAR(20),
  payment_method VARCHAR(20),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items(
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT,
  product_id INT,
  quantity INT(9),
  unit_price INT(9),
  total_price INT(9),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments(
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT,
  payment_date DATE,
  payment_amount INT(9),
  payment_method VARCHAR(20),
  payment_status VARCHAR(20) NOT NULL,
  transaction_id INT,
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE employees(
  employee_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(50),
  phone_number VARCHAR(10) NOT NULL,
  role VARCHAR(20),
  salary INT,
  hire_date DATE
);

CREATE TABLE inventory(
  inventory_id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT(9),
  quantity_added INT(9),
  quantity_removed INT(9),
  stock_level INT(9),
  inventory_date DATE,
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);