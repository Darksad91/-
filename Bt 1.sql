-- Viết lại code đúng
SELECT restaurant_name, address, rating
FROM Restaurants
WHERE district = ('Quận 1' OR district = 'Quận 3') 
AND rating > 4.0;

-- Lỗi logic do toán tử AND được ưu tiên kiểm tra trước nên câu lệnh bị hiểu nhầm là:
-- Lấy tất cả các quán ở Quận 1 (bất kể số rating) và những quán ở Quận 3 có rating > 4.0
-- >> Sửa lỗi bằng cách thêm dấu () để xác định điều kiện giữ liệu cho đúng.