CREATE DATABASE ss08_tsu;
USE ss08_tsu;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL
);

-- Tạo Unique Index cho cột email (ngăn trùng lặp và tăng tốc tìm kiếm)
CREATE UNIQUE INDEX uidx_email ON customers(email);

-- Tạo Index thường (Non-Unique) cho cột phone (cho phép trùng và tăng tốc tìm kiếm)
CREATE INDEX idx_phone ON customers(phone);

SHOW INDEX FROM customers;


SELECT * from customers;