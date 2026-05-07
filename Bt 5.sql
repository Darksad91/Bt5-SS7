-- 1. Giải pháp kiến trúc:
-- Scalar Subquery trong mệnh đề `SELECT`: Hoạt động như một cột ảo chứa một giá trị hằng số duy nhất (ở đây là mức giá trung bình). 
-- Tác dụng: Nó tự động tính toán và "lắp" giá trị trung bình này vào từng dòng của bảng chính. Nhờ đó, bạn có thể đặt dữ liệu chi tiết (tên, giá từng khóa) đứng cạnh dữ liệu tổng hợp (trung bình toàn sàn) để làm phép trừ mà không bị gom dòng như `GROUP BY`.

-- 2. Câu lệnh SQL:
SELECT 
    title, 
    price, 
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;