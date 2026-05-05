-- Xác định dữ liệu:
+ Dữ liệu đầu vào: new_order (đơn hàng mới)

-- Logic kiểm tra chặn bẫy:
- If (min_trust_score < 0) {
min_trust_score = 0
} else if (min_trust_score > 100){
min_trust_score = 100
} else

-- Logic kiểm tra tài xế:
- status = 'AVAILABLE'
- trust_score > min_trust_score
- Sắp xếp Drivers có distance_km gần nhất --> Chọn sắp xếp tăng dần (ASC) để lấy những người đầu tiên gần nhất.
- trust_score sắp xếp giảm dần (DESC) để lấy những người đầu có trust_score cao nhất.

-- Câu lệnh MySQL hoàn chỉnh.
SELECT *
FROM Drivers
WHERE status = 'AVAILABLE' 
AND trust_score > min_trust_score
ORDER BY distance_km ASC, trust_score DESC;