/*id != NULL trong SQL = UNKNOWN (không phải TRUE)
Mà trong AND:
TRUE AND TRUE AND UNKNOWN → UNKNOWN
WHERE chỉ lấy TRUE, còn UNKNOWN bị loại*/
-- đúng 
SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);