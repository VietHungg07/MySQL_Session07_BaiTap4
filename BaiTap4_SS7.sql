/*
1. NOT IN (1,2,NULL) bị lỗi logic vì:
- NULL không phải giá trị xác định
- So sánh với NULL luôn trả về UNKNOWN
- NOT IN được chuyển thành AND nhiều điều kiện
  id <> 1 AND id <> 2 AND id <> NULL
- id <> NULL = UNKNOWN
- TRUE AND TRUE AND UNKNOWN = UNKNOWN
- WHERE chỉ lấy TRUE → tất cả bị loại → trả về 0 dòng

2. Cách khắc phục
- Loại NULL ngay trong subquery
- Thêm điều kiện: course_id IS NOT NULL
*/
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL -- THÊM is not null ở đây
);