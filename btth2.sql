USE cntt3_data;

-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho
SELECT *
FROM products
WHERE 
	category = 'Nước giải khát'
	AND price BETWEEN 10000 AND 50000
	AND stock > 0; 
    
-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
SELECT *
FROM customers
WHERE
	full_name LIKE 'Nguyễn%'
    OR address = '%Hà Nội%';
    
-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu
SELECT 
o.id,
o.order_date,
o.status,
c.full_name
FROM orders o
INNER JOIN customers c
ON c.id = o.customer_id
ORDER BY order_date DESC;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: tên khách hàng, ngày mua, tên sản phẩm, số lượng mua, đơn giá
SELECT 
c.full_name,
o.order_date,
p.product_name,
od.quantity,
od.total_price
FROM order_details od
INNER JOIN orders o
ON o.id = od.order_id
INNER JOIN customers c
ON c.id =  o.customer_id
INNER JOIN products p
ON p.id = od.product_id;

-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu lấy thông tin của họ. 
SELECT *
FROM customers
WHERE id NOT IN (
	SELECT customer_id
    FROM orders
);