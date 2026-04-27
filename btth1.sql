USE cntt3_data;

-- 1. Bảng customers
CREATE TABLE customers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255),
    customer_type VARCHAR(10) CHECK (customer_type IN ('Normal', 'VIP'))
);

-- 2. Bảng products
CREATE TABLE products (
    id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(15, 2) NOT NULL,
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

-- 3. Bảng orders
CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- 4. Bảng order_details
CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);


INSERT INTO customers (id, full_name, phone, address, customer_type) VALUES
(1, 'Nguyễn Văn A', '0901234567', 'Hà Nội', 'VIP'),
(2, 'Trần Thị B', '0912345678', 'Hồ Chí Minh', 'VIP'),
(3, 'Lê Văn C', '0923456789', 'Đà Nẵng', 'Normal'),
(4, 'Phạm Thị D', '0934567890', 'Hải Phòng', 'Normal'),
(5, 'Hoàng Văn E', '0945678901', 'Cần Thơ', 'Normal'),
(6, 'Vũ Thị F', '0956789012', 'Nha Trang', 'Normal'), 
(7, 'Đặng Văn G', '0967890123', 'Huế', 'Normal');    


INSERT INTO products (id, product_name, category, price, stock) VALUES
(1, 'Laptop Dell', 'Điện tử', 15000000, 20),
(2, 'Chuột Logitech', 'Điện tử', 500000, 50),
(3, 'Bàn phím cơ', 'Điện tử', 1200000, 30),
(4, 'Áo thun nam', 'Thời trang', 200000, 100),
(5, 'Quần jean nữ', 'Thời trang', 350000, 80),
(6, 'Váy dạ hội', 'Thời trang', 800000, 40),
(7, 'Giày thể thao', 'Thời trang', 1500000, 60),
(8, 'Đắc Nhân Tâm', 'Sách', 100000, 200),
(9, 'Nhà Giả Kim', 'Sách', 90000, 150),
(10, 'Sách Lập Trình C++', 'Sách', 120000, 0); 

INSERT INTO orders (id, customer_id, order_date, status) VALUES
(1, 1, '2026-04-20', 'completed'),
(2, 2, '2026-04-21', 'completed'),
(3, 3, '2026-04-22', 'cancelled'), 
(4, 4, '2026-04-23', 'completed'),
(5, 5, '2026-04-24', 'completed');

INSERT INTO order_details (id, order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1, 15000000),
(2, 1, 2, 2, 1000000),
(3, 1, 3, 1, 1200000),
(4, 2, 4, 3, 600000),
(5, 2, 5, 2, 700000),
(6, 3, 8, 1, 100000),
(7, 3, 9, 2, 180000),
(8, 4, 6, 1, 800000),
(9, 4, 7, 1, 1500000),
(10, 5, 1, 1, 15000000),
(11, 5, 4, 2, 400000),
(12, 5, 8, 1, 100000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1 AND stock >= 5;