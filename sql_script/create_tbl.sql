
use attendence_db;
CREATE TABLE department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    hod_name VARCHAR(100)
);
create table student (
student_id int auto_increment primary key,
first_name varchar(100)  not null ,
l_name varchar(100),
gender enum('male','female','other'),
email varchar(25) unique ,
dob date,
department_id int not null,
 enrollment_year YEAR,
foreign key (department_id) references department(department_id)




);

create table subject(
subject_id int primary key auto_increment,
student_name varchar(100)  not null,
department_id int not null ,
foreign key (department_id) references department(department_id)
);
create table attendance(
attendance_id int primary key auto_increment,
student_id int not null ,
subject_id int not null,
attendance_date  date not null,
status enum('present','absent'),
foreign key (student_id) references student(student_id),
foreign key (subject_id) references subject(subject_id)
);
CREATE TABLE performance (
    performance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    exam_type VARCHAR(50), 
    marks_obtained DECIMAL(5,2),
    max_marks DECIMAL(5,2),
    exam_date DATE,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (subject_id) REFERENCES subject(subject_id)
);


