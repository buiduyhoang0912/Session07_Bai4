/* 
1. NOT IN (1, 2, NULL) hệ thống sẽ hiểu là id <> 1 and id<>2 and id<>null , mà điều kiện where chỉ cho các dòng có kết quả true đi qua , nên 
khi gặp null trong danh sách not in , toàn bộ các dòng đều bị loại bỏ , kết quả trả về sẽ là tập hợp rỗng gây nên lỗi truy vấn bên ngoài
2. Thêm WHERE và NOT IN để lọc NULL */
-- thực thi 
 SELECT * FROM Courses c
 WHERE NOT EXISTS (SELECT 1 FROM Enrollments e WHERE e.course_id = c.id)