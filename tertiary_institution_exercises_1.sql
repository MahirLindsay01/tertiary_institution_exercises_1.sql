CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    major VARCHAR(100) NOT NULL,
    year_of_study INT NOT NULL
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students (student_id, name, major, year_of_study)
VALUES
(1, 'John Smith', 'Computer Science', 1),
(2, 'Sarah Johnson', 'Information Technology', 2),
(3, 'Michael Brown', 'Business Management', 3),
(4, 'Emily Davis', 'Accounting', 2),
(5, 'David Wilson', 'Software Engineering', 4);

INSERT INTO Courses (course_id, course_name, department, credits)
VALUES
(101, 'Introduction to Programming', 'Computer Science', 15),
(102, 'Database Systems', 'Information Technology', 20),
(103, 'Business Communication', 'Business', 15),
(104, 'Financial Accounting', 'Accounting', 20),
(105, 'Web Development', 'Computer Science', 15);

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date)
VALUES
(1001, 1, 101, '2026-01-15'),
(1002, 1, 102, '2026-01-16'),
(1003, 2, 102, '2026-01-16'),
(1004, 3, 103, '2026-01-17'),
(1005, 4, 104, '2026-01-18'),
(1006, 5, 105, '2026-01-19');
