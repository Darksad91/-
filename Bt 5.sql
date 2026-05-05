-- Giải pháp kiến trúc (công cụ dùng)

- Công cụ cần là:

CASE WHEN ... THEN ... ELSE ... END

+ Cho phép viết if/else trực tiếp trong SQL
+ Tạo ra cột ảo (computed column) ngay trong SELECT
+ Không cần sửa dữ liệu trong DB

-- Tư duy xử lý:

- Ta cần:

+ Trả về:
   1. Tên_Khách_Hàng
   2.Xep_Hang (tự tạo)
+ Dựa vào total_orders
+ Có xử lý cả NULL

-- Bẫy dữ liệu NULL:
- Nếu không xử lý:

+ WHEN total_orders < 100

--> Nếu total_orders = NULL:

1. So sánh luôn FALSE

2. SQL sẽ rơi xuống ELSE (hoặc sai logic)

- Cách xử lý:

+ Dùng COALESCE:
 --> COALESCE(total_orders, 0)
 --> Có nghĩa là:
+ Nếu NULL → thay bằng 0 vì:
-- user mới = chưa có đơn = 0 đơn

-- Code hoàn chỉnh:
SELECT 
    name AS Ten_Khach_Hang,
    CASE
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;