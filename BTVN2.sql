CREATE DATABASE BAION2;
USE BAION2;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(15, 2) CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(15, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (id, full_name, phone, address, customer_type) VALUES
(1, 'Nguyễn Anh Quân', '0912000111', 'Hà Nội', 'VIP'),
(2, 'Trần Minh Tâm', '0987000222', 'TP. HCM', 'Normal'),
(3, 'Nguyễn Thị Hoa', '0903000333', 'Đà Nẵng', 'VIP'),
(4, 'Phạm Đức Thắng', '0934000444', 'Hà Nội', 'Normal'),
(5, 'Lê Thanh Hải', '0978000555', 'Cần Thơ', 'Normal'),
(6, 'Nguyễn Văn Bình', '0961000666', 'Hải Phòng', 'Normal'),
(7, 'Đỗ Mỹ Linh', '0945000777', 'Huế', 'Normal');      
INSERT INTO products (id, product_name, category, price, stock) VALUES
(1, 'Coca Cola 330ml', 'Nước giải khát', 12000, 100),
(2, 'Trà Xanh Không Độ', 'Nước giải khát', 15000, 50),
(3, 'Nước Cam Ép', 'Nước giải khát', 25000, 20),
(4, 'Bánh Quy Bơ', 'Thực phẩm', 45000, 30),
(5, 'Mì Tôm Hảo Hảo', 'Thực phẩm', 5000, 200),
(6, 'Sữa Tươi Tiệt Trùng', 'Thực phẩm', 35000, 40),
(7, 'Bút Bi Thiên Long', 'Văn phòng phẩm', 4000, 500),
(8, 'Sổ Tay A5', 'Văn phòng phẩm', 55000, 15),
(9, 'Kẹp Giấy Màu', 'Văn phòng phẩm', 10000, 10),
(10, 'Pepsi Zero', 'Nước giải khát', 12000, 0); 
INSERT INTO orders (id, customer_id, order_date, status) VALUES
(1, 1, '2026-04-20 09:30:00', 'completed'),
(2, 2, '2026-04-21 14:15:00', 'completed'),
(3, 3, '2026-04-22 10:00:00', 'cancelled'),
(4, 4, '2026-04-24 16:45:00', 'completed'),
(5, 5, '2026-04-25 11:20:00', 'completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
-- Đơn 1 (3 sản phẩm)
(1, 1, 5, 60000), 
(1, 4, 1, 45000), 
(1, 7, 10, 40000),
-- Đơn 2 (2 sản phẩm)
(2, 2, 2, 30000), 
(2, 8, 1, 55000),
-- Đơn 3 (2 sản phẩm - Cancelled)
(3, 3, 1, 25000), 
(3, 6, 2, 70000),
-- Đơn 4 (2 sản phẩm)
(4, 5, 5, 25000), 
(4, 1, 2, 24000),
-- Đơn 5 (3 sản phẩm)
(5, 9, 1, 10000), 
(5, 4, 2, 90000), 
(5, 2, 3, 45000);
-- câu 1
SELECT *
FROM products
WHERE category = 'Nước giải khát'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;
  
-- Câu 2
SELECT * FROM customers
WHERE full_name LIKE 'Nguyễn %' 
   OR address = 'Hà Nội';
   
-- câu 3
SELECT 
    o.id AS Ma_Don, 
    o.order_date AS Ngay_Mua, 
    o.status AS Trang_Thai, 
    c.full_name AS Ten_Khach_Hang
FROM orders as o
JOIN customers as c
ON o.customer_id = c.id
ORDER BY o.order_date DESC;

-- Câu 4
SELECT 
    c.full_name AS Ten_Khach_Hang,
    o.order_date AS Ngay_Mua,
    p.product_name AS Ten_San_Pham,
    od.quantity AS So_Luong,
    p.price AS Don_Gia
FROM customers c
JOIN orders  as o
ON c.id = o.customer_id
JOIN order_details as od
ON o.id = od.order_id
JOIN products as p
ON od.product_id = p.id;

-- câu 5
SELECT 
    c.id, 
    c.full_name, 
    c.phone, 
    c.address
FROM customers as c
LEFT JOIN orders as o
 ON c.id = o.customer_id
WHERE o.id IS NULL;   