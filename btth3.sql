USE cntt3_data;

-- Tính tổng số tiền thu được từ siêu thị các đơn có trạng thái 'completed'
SELECT SUM(total_price) AS total_price
FROM order_details
WHERE order_id IN (
	SELECT id
    FROM orders
    WHERE status ='completed'
);

-- Thống kê xem mỗi danh mục sản phẩm đang có bao nhiêu mặt hàng và giá trung bình của danh mục đó tên danh mục, số lượng SP, giá trung bình
SELECT 
category,
COUNT(category) AS category,
AVG(price) avg
FROM products
GROUP BY category;

-- Tìm những Khách hàng đã chi tổng cộng trên 500.000đ đơn có trạng thái 'completed' in ra tên khách và tổng tiền đã chi
SELECT 
c.full_name,
SUM(od.total_price)
FROM order_details od
INNER JOIN orders o
ON o.id = od.order_id
INNER JOIN customers c
ON c.id =  o.customer_id
INNER JOIN products p
ON p.id = od.product_id
WHERE od.total_price > 500000
GROUP BY c.full_name;

-- Tìm những sản phẩm có giá bán cao hơn mức giá bán trung bình của toàn bộ siêu thị
SELECT product_name
FROM products
WHERE price > (SELECT AVG(price) FROM products);