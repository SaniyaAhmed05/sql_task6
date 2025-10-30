-- ==========================
-- INSERT DATA FOR 5 TABLES (20 RECORDS EACH)
-- ==========================

-- 1️⃣ Department Table
INSERT INTO department (department_name, hod_name) VALUES
('Computer Science', 'Dr. A. Sharma'),
('Information Technology', 'Dr. P. Mehta'),
('Electronics', 'Dr. S. Iyer'),
('Mechanical', 'Dr. K. Rao'),
('Civil', 'Dr. R. Verma'),
('Biotechnology', 'Dr. M. Patel'),
('Mathematics', 'Dr. C. Nair'),
('Physics', 'Dr. D. Ghosh'),
('Chemistry', 'Dr. L. Thomas'),
('Business Administration', 'Dr. N. Kapoor'),
('Accounting', 'Dr. R. Bhattacharya'),
('Economics', 'Dr. J. Pillai'),
('Statistics', 'Dr. F. Kumar'),
('Psychology', 'Dr. V. Singh'),
('English Literature', 'Dr. R. Sen'),
('History', 'Dr. P. Banerjee'),
('Political Science', 'Dr. H. Das'),
('Sociology', 'Dr. S. Ali'),
('Fine Arts', 'Dr. T. Bose'),
('Philosophy', 'Dr. G. Joseph');

-- 2️⃣ Student Table (email shortened to 10 chars before domain)
INSERT INTO student (first_name, l_name, gender, dob, email, department_id, enrollment_year) VALUES
('Ayesha', 'Khan', 'Female', '2004-02-15', 'ayeshakhn@example.com', 1, 2023),
('Rohit', 'Sharma', 'Male', '2003-11-10', 'rohitshrma@example.com', 1, 2022),
('Neha', 'Patel', 'Female', '2004-05-20', 'nehapatel@example.com', 2, 2023),
('Aditya', 'Rao', 'Male', '2003-09-25', 'adityarao@example.com', 3, 2023),
('Farhan', 'Ali', 'Male', '2002-07-12', 'farhanali@example.com', 4, 2021),
('Meera', 'Das', 'Female', '2004-01-05', 'meeradas@example.com', 5, 2023),
('Ravi', 'Verma', 'Male', '2003-06-22', 'raviverma@example.com', 6, 2022),
('Simran', 'Kaur', 'Female', '2004-03-14', 'simrankaur@example.com', 7, 2023),
('Irfan', 'Sheikh', 'Male', '2003-08-19', 'irfanshk@example.com', 8, 2022),
('Priya', 'Nair', 'Female', '2004-12-03', 'priyanair@example.com', 9, 2023),
('Karan', 'Mehta', 'Male', '2003-02-11', 'karanmehta@example.com', 10, 2022),
('Sneha', 'Joshi', 'Female', '2004-10-18', 'snehjoshi@example.com', 11, 2023),
('Vivek', 'Singh', 'Male', '2003-04-27', 'viveksing@example.com', 12, 2023),
('Anjali', 'Roy', 'Female', '2004-07-29', 'anjaliroy@example.com', 13, 2023),
('Nikhil', 'Tiwari', 'Male', '2003-09-16', 'nikhiltiw@example.com', 14, 2022),
('Sara', 'George', 'Female', '2004-01-25', 'sarageorg@example.com', 15, 2023),
('Amit', 'Bansal', 'Male', '2002-06-10', 'amitbansal@example.com', 16, 2021),
('Pooja', 'Yadav', 'Female', '2004-05-07', 'poojayadv@example.com', 17, 2023),
('Rohan', 'Gupta', 'Male', '2003-10-02', 'rohangupt@example.com', 18, 2023),
('Zara', 'Hussain', 'Female', '2004-11-21', 'zarahussa@example.com', 19, 2022);

-- 3️⃣ Subject Table
INSERT INTO subject (subject_name, department_id) VALUES
('Database Systems', 1),
('Data Structures', 1),
('Networking Fundamentals', 2),
('Digital Circuits', 3),
('Thermodynamics', 4),
('Structural Design', 5),
('Genetic Engineering', 6),
('Linear Algebra', 7),
('Quantum Physics', 8),
('Organic Chemistry', 9),
('Business Analytics', 10),
('Financial Accounting', 11),
('Microeconomics', 12),
('Probability & Statistics', 13),
('Cognitive Psychology', 14),
('Shakespearean Literature', 15),
('World History', 16),
('Political Theory', 17),
('Sociological Research', 18),
('Modern Art', 19);

-- 4️⃣ Attendance Table
INSERT INTO attendance (student_id, subject_id, attendance_date, status) VALUES
(1, 1, '2025-10-01', 'Present'),
(1, 2, '2025-10-02', 'Absent'),
(2, 1, '2025-10-01', 'Present'),
(3, 3, '2025-10-01', 'Present'),
(4, 4, '2025-10-01', 'Absent'),
(5, 5, '2025-10-01', 'Present'),
(6, 6, '2025-10-01', 'Present'),
(7, 7, '2025-10-01', 'Absent'),
(8, 8, '2025-10-01', 'Present'),
(9, 9, '2025-10-01', 'Present'),
(10, 10, '2025-10-01', 'Absent'),
(11, 11, '2025-10-01', 'Present'),
(12, 12, '2025-10-01', 'Present'),
(13, 13, '2025-10-01', 'Absent'),
(14, 14, '2025-10-01', 'Present'),
(15, 15, '2025-10-01', 'Present'),
(16, 16, '2025-10-01', 'Present'),
(17, 17, '2025-10-01', 'Absent'),
(18, 18, '2025-10-01', 'Present'),
(19, 19, '2025-10-01', 'Present');

-- 5️⃣ Performance Table
INSERT INTO performance (student_id, subject_id, exam_type, marks_obtained, max_marks, exam_date) VALUES
(1, 1, 'Midterm', 78, 100, '2025-09-20'),
(1, 1, 'Final', 84, 100, '2025-10-20'),
(2, 2, 'Midterm', 66, 100, '2025-09-21'),
(2, 2, 'Final', 72, 100, '2025-10-21'),
(3, 3, 'Midterm', 81, 100, '2025-09-22'),
(3, 3, 'Final', 89, 100, '2025-10-22'),
(4, 4, 'Midterm', 55, 100, '2025-09-23'),
(4, 4, 'Final', 68, 100, '2025-10-23'),
(5, 5, 'Midterm', 75, 100, '2025-09-24'),
(5, 5, 'Final', 80, 100, '2025-10-24'),
(6, 6, 'Midterm', 62, 100, '2025-09-25'),
(6, 6, 'Final', 70, 100, '2025-10-25'),
(7, 7, 'Midterm', 59, 100, '2025-09-26'),
(7, 7, 'Final', 64, 100, '2025-10-26'),
(8, 8, 'Midterm', 85, 100, '2025-09-27'),
(8, 8, 'Final', 90, 100, '2025-10-27'),
(9, 9, 'Midterm', 77, 100, '2025-09-28'),
(9, 9, 'Final', 82, 100, '2025-10-28'),
(10, 10, 'Midterm', 71, 100, '2025-09-29'),
(10, 10, 'Final', 76, 100, '2025-10-29');
