-- Giải pháp
-- cách 1 sài OR:
SELECT * 
FROM Orders
WHERE cancel_reason = 'KHACH_HUY'
   OR cancel_reason = 'QUAN_DONG_CUA'
   OR cancel_reason = 'KHONG_CO_TAI_XE'
   OR cancel_reason = 'BOM_HANG';
   
-- cách 2 sài IN:
SELECT * 
FROM Orders
WHERE cancel_reason IN ('KHACH_HUY','QUAN_DONG_CUA','KHONG_CO_TAI_XE','BOM_HANG');

-- so sánh : về code sạch:  thì sài In sẽ gọn và tiện hơn OR
           -- về mở rộng :sau này cần thêm nhiều điều kiện hơn thì sài In vẫn dễ hơn sài OR
           -- về hiệu năng: cả hai đều xêm xêm nhau
-- Trả lời câu hỏi: Trong SQL toán tử IN dùng để so sánh một cột với một dánh ách giá trị,cú pháp đúng phải có ít nhất 1 phần tử
-- Ví dụ: WHERE column IN (value1, value2, ...)
-- Nếu danh sách rỗng : WHERE column IN () -> sai cú pháp
-- CHẶN MẢNG RỖNG
-- IF reasons IS EMPTY THEN
-- RETURN []   
-- END IF
-- SQL tốt nhất:
SELECT *
FROM Orders
WHERE cancel_reason IN (:reasons);