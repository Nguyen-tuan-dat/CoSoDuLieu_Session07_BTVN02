CREATE DATABASE btvn02_ss07;
USE btvn02_ss07;

/*
DERIVED TABLE (bảng dẫn xuất) là:
- Kết quả tạm thời của một subquery đặt trong mệnh đề FROM
- Được dùng như một bảng ảo để truy vấn tiếp
Vì sao phải có alias?
- SQL yêu cầu mỗi bảng trong FROM phải có tên để tham chiếu
- Derived table cũng được coi là một bảng
- Không có alias -> SQL không biết gọi bảng này là gì -> báo lỗi
=> Quy tắc: Derived table bắt buộc phải có alias
*/

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;