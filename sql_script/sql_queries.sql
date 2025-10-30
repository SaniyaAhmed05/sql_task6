# sql queries script 
1. Total number of attendance records for each student
SELECT s.student_id, s.first_name, s.l_name, COUNT(a.attendance_id) AS total_records
FROM attendance a
JOIN student s ON a.student_id = s.student_id
GROUP BY s.student_id;
2. Total number of days each student was present in October 2025
SELECT s.student_id, s.first_name, s.l_name,
       COUNT(*) AS days_present
FROM attendance a
JOIN student s ON a.student_id = s.student_id
WHERE a.status = 'present'
  AND MONTH(a.attendance_date) = 10
  AND YEAR(a.attendance_date) = 2025
GROUP BY s.student_id;
3. Attendance percentage for each student across all subjects
SELECT s.student_id, s.first_name, s.l_name,
       ROUND(SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attendance_percentage
FROM attendance a
JOIN student s ON a.student_id = s.student_id
GROUP BY s.student_id;
4. Students below 75% attendance
SELECT s.student_id, s.first_name, s.l_name,
       ROUND(SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attendance_percentage
FROM attendance a
JOIN student s ON a.student_id = s.student_id
GROUP BY s.student_id
HAVING attendance_percentage < 75;
5. Average attendance percentage per department
SELECT d.department_name,
       ROUND(AVG(attendance_rate), 2) AS avg_attendance_percentage
FROM (
    SELECT s.department_id,
           SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS attendance_rate
    FROM attendance a
    JOIN student s ON a.student_id = s.student_id
    GROUP BY s.student_id
) AS sub
JOIN department d ON d.department_id = sub.department_id
GROUP BY d.department_name;
6. Subjects with highest and lowest overall attendance
SELECT sub.subject_id, sub.student_name AS subject_name,
       ROUND(SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS subject_attendance
FROM attendance a
JOIN subject sub ON a.subject_id = sub.subject_id
GROUP BY sub.subject_id
ORDER BY subject_attendance DESC;
7. Dates with maximum number of absentees
SELECT attendance_date, COUNT(*) AS total_absent
FROM attendance
WHERE status = 'absent'
GROUP BY attendance_date
ORDER BY total_absent DESC;
8. Department-wise breakdown of Present vs Absent
SELECT d.department_name,
       SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) AS total_present,
       SUM(CASE WHEN a.status = 'absent' THEN 1 ELSE 0 END) AS total_absent
FROM attendance a
JOIN student s ON a.student_id = s.student_id
JOIN department d ON s.department_id = d.department_id
GROUP BY d.department_name;
9. Student with highest attendance in each department
SELECT d.department_name, s.first_name, s.l_name,
       ROUND(SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attendance_percentage
FROM attendance a
JOIN student s ON a.student_id = s.student_id
JOIN department d ON s.department_id = d.department_id
GROUP BY s.student_id
HAVING attendance_percentage = (
  SELECT MAX(ROUND(SUM(CASE WHEN a2.status = 'present' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2))
  FROM attendance a2
  JOIN student s2 ON a2.student_id = s2.student_id
  WHERE s2.department_id = s.department_id
);

10. Students with 100% attendance for the month
SELECT s.student_id, s.first_name, s.l_name
FROM attendance a
JOIN student s ON a.student_id = s.student_id
WHERE MONTH(a.attendance_date) = 10 AND YEAR(a.attendance_date) = 2025
GROUP BY s.student_id
HAVING SUM(CASE WHEN a.status = 'present' THEN 1 ELSE 0 END) = COUNT(*);