-- Giải pháp 1: Dùng OR
SELECT *
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';

--> Ý nghĩa
+ So sánh từng giá trị một
+ Nếu 1 trong các điều kiện đúng → lấy đơn

-- Giải pháp 2: Dùng IN(...)
SELECT *
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

--> Ý nghĩa
+ IN = kiểm tra “thuộc tập hợp”
+ Viết gọn thay cho nhiều OR

-- Bảng so sánh:
-----------------------------------------------------------------------------------------------------------
| Tiêu chí             | OR                                       | IN                                    |
| -------------------- | -----------------------------------------| ------------------------------------- |
| Code sạch            | Dài, rối khi nhiều điều kiện             | Ngắn, rõ ràng                         |
| Mở rộng (20 lý do)   | Viết rất dài, khó maintain               | Chỉ cần thêm vào list                 |
| Hiệu năng SQL Engine | Có thể chậm hơn (parse nhiều điều kiện)  | Tối ưu hơn (engine xử lý như tập hợp) |
-----------------------------------------------------------------------------------------------------------

-- Xử lý bẩy và chốt code:
- Code MySQL hoàn chỉnh:

SELECT *
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

- Logic ở đây là:
+ if (reasonList == null OR reasonList.length == 0) {
    return []  // không query DB luôn
}