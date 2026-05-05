-- Viết lại code đúng
SELECT restaurant_name, created_at
FROM Restaurants
ORDER BY created_at 	DESC;
LIMIT 5;

-- lỗi logic ở đây là do chưa có điều kiện để lấy dữ liệu nên trong hàng loạt các nhà hàng đã được thêm vào trước đó nó sẽ lấy ngẫu nhiên hàng hoạt mỗi khi câu lệnh được chạy
-- >> Sửa lỗi bằng cách thêm chức năng sắp xếp lại giữ liệu để lấy dữ liệu mới nhất thì sẽ kiểm soát được dữ liệu đúng.
