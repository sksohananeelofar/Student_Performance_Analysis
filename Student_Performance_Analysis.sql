USE Student_Performance;
SELECT * FROM student_performance_cleaned;
SELECT COUNT(*) 
FROM student_performance_cleaned;
SELECT AVG(final_score)
FROM student_performance_cleaned;
DESCRIBE student_performance_cleaned;
SHOW COLUMNS FROM student_performance_cleaned;
SELECT AVG(marks)
FROM student_performance_cleaned;
SELECT MAX(marks)
FROM student_performance_cleaned;
SELECT MIN(marks)
FROM student_performance_cleaned;
SELECT gender, COUNT(*)
FROM student_performance_cleaned
GROUP BY gender;
SELECT subject, AVG(marks)
FROM student_performance_cleaned
GROUP BY subject;
SELECT class, COUNT(*) AS total_students
FROM student_performance_cleaned
GROUP BY class;
SELECT result, COUNT(*) AS total_students
FROM student_performance_cleaned
GROUP BY result;
SELECT
    result,
    COUNT(*) AS total_students,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM student_performance_cleaned), 2) AS percentage
FROM student_performance_cleaned
GROUP BY result;
SELECT ROUND(AVG(attendance), 2)
FROM student_performance_cleaned;
SELECT student_id, name, subject, marks
FROM student_performance_cleaned
WHERE marks > 90
ORDER BY marks DESC;
SELECT * 
FROM student_performance_cleaned
WHERE marks > 90;
SELECT COUNT(*) AS students_above_90
FROM student_performance_cleaned
WHERE marks > 90;
SELECT COUNT(*) AS students_below_40
FROM student_performance_cleaned
WHERE marks < 40;
SELECT MAX(attendance)
FROM student_performance_cleaned;
SELECT MIN(attendance)
FROM student_performance_cleaned;
SELECT gender, ROUND(AVG(marks), 2) AS average_marks
FROM student_performance_cleaned
GROUP BY gender;
SELECT examtype, ROUND(AVG(marks), 2) AS average_marks
FROM student_performance_cleaned
GROUP BY examtype;
SHOW COLUMNS FROM student_performance_cleaned;
SELECT exam_type, ROUND(AVG(marks), 2) AS average_marks
FROM student_performance_cleaned
GROUP BY exam_type;
SELECT subject, COUNT(*) AS total_students
FROM student_performance_cleaned
GROUP BY subject;
SELECT student_id, student_name, subject, marks
FROM student_performance_cleaned
ORDER BY marks DESC
LIMIT 5;
SELECT student_id, student_name, marks
FROM student_performance_cleaned
ORDER BY marks DESC
LIMIT 5;
SHOW COLUMNS FROM student_performance_cleaned;
SELECT Student_ID, Student_Name, marks
FROM student_performance_cleaned
ORDER BY marks DESC
LIMIT 5;
SELECT subject, SUM(marks) AS total_marks
FROM student_performance_cleaned
GROUP BY subject;
SELECT *
FROM student_performance_cleaned
ORDER BY attendance DESC
LIMIT 5;