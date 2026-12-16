-- University Course Management System

-- Create database
CREATE DATABASE UniversityCourseDB;
USE UniversityCourseDB;

-- Create tables

-- Departments table
CREATE TABLE Departments (
    DepartmentID   INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(50) NOT NULL
);

-- Students table
CREATE TABLE Students (
    StudentID      INT PRIMARY KEY AUTO_INCREMENT,
    FirstName      VARCHAR(30)  NOT NULL,
    LastName       VARCHAR(30)  NOT NULL,
    Email          VARCHAR(100) UNIQUE NOT NULL,
    BirthDate      DATE,
    EnrollmentDate DATE NOT NULL
);

-- Instructors table
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName    VARCHAR(30)  NOT NULL,
    LastName     VARCHAR(30)  NOT NULL,
    Email        VARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT,
    Salary       DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments (DepartmentID)
);

-- Courses table
CREATE TABLE Courses (
    CourseID     INT PRIMARY KEY AUTO_INCREMENT,
    CourseName   VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits      INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments (DepartmentID)
);

-- Enrollments table
CREATE TABLE Enrollments (
    EnrollmentID   INT PRIMARY KEY AUTO_INCREMENT,
    StudentID      INT,
    CourseID       INT,
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Students (StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses (CourseID)
);

-- Insert sample data

-- Departments data
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics');

-- Students data
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1,  'John',   'Doe',    'john.doe@email.com',     '2000-01-15', '2022-08-01'),
(2,  'Jane',   'Smith',  'jane.smith@email.com',   '1999-05-25', '2021-08-01'),
(3,  'Rahul',  'Sharma', 'rahul.sharma@email.com', '2001-03-10', '2023-08-01'),
(4,  'Priya',  'Patel',  'priya.patel@email.com',  '2002-07-21', '2024-08-01'),
(5,  'Amit',   'Verma',  'amit.verma@email.com',   '2000-11-02', '2020-08-01'),
(6,  'Neha',   'Shah',   'neha.shah@email.com',    '2001-09-14', '2022-08-01'),
(7,  'Karan',  'Joshi',  'karan.joshi@email.com',  '2003-02-18', '2025-08-01'),
(8,  'Sneha',  'Iyer',   'sneha.iyer@email.com',   '2002-04-30', '2023-08-01'),
(9,  'Rohan',  'Gupta',  'rohan.gupta@email.com',  '1999-12-05', '2021-08-01'),
(10, 'Meera',  'Kapoor', 'meera.kapoor@email.com', '2003-06-09', '2024-08-01'),
(11, 'Vikram', 'Rao',    'vikram.rao@email.com',   '2001-01-27', '2022-08-01'),
(12, 'Diya',   'Nair',   'diya.nair@email.com',    '2002-10-12', '2025-08-01');

-- Instructors data
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 85000.00),
(2, 'Bob',   'Lee',     'bob.lee@univ.com',       2, 72000.00),
(3, 'Carol', 'White',   'carol.white@univ.com',   1, 92000.00),
(4, 'David', 'Brown',   'david.brown@univ.com',   3, 78000.00);

-- Courses data
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures',     2, 4),
(103, 'Calculus',            2, 4),
(104, 'Linear Algebra',      2, 3),
(105, 'Quantum Physics',     3, 4),
(106, 'Database Design',     1, 3);

-- Enrollments data
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1,  1,  101, '2022-08-01'),
(2,  2,  101, '2021-08-01'),
(3,  3,  101, '2023-08-01'),
(4,  4,  101, '2024-08-01'),
(5,  5,  101, '2020-08-01'),
(6,  6,  101, '2022-08-01'),
(7,  7,  101, '2025-08-01'),
(8,  8,  101, '2023-08-01'),
(9,  9,  101, '2021-08-01'),
(10, 10, 101, '2024-08-01'),
(11, 11, 101, '2022-08-01'),
(12, 1,  102, '2022-08-01'),
(13, 2,  102, '2021-08-01'),
(14, 3,  102, '2023-08-01'),
(15, 5,  102, '2020-08-01'),
(16, 6,  102, '2022-08-01'),
(17, 9,  102, '2021-08-01'),
(18, 4,  103, '2024-08-01'),
(19, 7,  103, '2025-08-01'),
(20, 8,  103, '2023-08-01'),
(21, 3,  104, '2023-08-01'),
(22, 10, 104, '2024-08-01'),
(23, 11, 105, '2022-08-01');

-- View all tables
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Instructors;
SELECT * FROM Courses;
SELECT * FROM Enrollments;

-- =====================================================
-- QUERIES
-- =====================================================

-- 1. CRUD operations on all tables

-- Departments: Create
INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES (4, 'Chemistry');

-- Departments: Read
SELECT * FROM Departments;

-- Departments: Update
UPDATE Departments
SET DepartmentName = 'Chemical Science'
WHERE DepartmentID = 4;

-- Departments: Delete
DELETE FROM Departments
WHERE DepartmentID = 4;

-- Students: Create
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (13, 'Ananya', 'Reddy', 'ananya.reddy@email.com', '2003-08-19', '2026-08-01');

-- Students: Read
SELECT * FROM Students;

-- Students: Update
UPDATE Students
SET Email = 'ananya.r@email.com'
WHERE StudentID = 13;

-- Students: Delete
DELETE FROM Students
WHERE StudentID = 13;

-- Instructors: Create
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES (5, 'Emma', 'Clark', 'emma.clark@univ.com', 3, 70000.00);

-- Instructors: Read
SELECT * FROM Instructors;

-- Instructors: Update
UPDATE Instructors
SET Salary = 75000.00
WHERE InstructorID = 5;

-- Instructors: Delete
DELETE FROM Instructors
WHERE InstructorID = 5;

-- Courses: Create
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES (107, 'Thermodynamics', 3, 3);

-- Courses: Read
SELECT * FROM Courses;

-- Courses: Update
UPDATE Courses
SET Credits = 4
WHERE CourseID = 107;

-- Courses: Delete
DELETE FROM Courses
WHERE CourseID = 107;

-- Enrollments: Create
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (24, 12, 106, '2026-08-01');

-- Enrollments: Read
SELECT * FROM Enrollments;

-- Enrollments: Update
UPDATE Enrollments
SET EnrollmentDate = '2026-09-01'
WHERE EnrollmentID = 24;

-- Enrollments: Delete
DELETE FROM Enrollments
WHERE EnrollmentID = 24;

-- 2. Students who enrolled after 2022
SELECT StudentID, FirstName, LastName, EnrollmentDate
FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

-- 3. Mathematics courses (limit 5)
SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
INNER JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- 4. Courses with more than 5 students
SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
INNER JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- 5. Students enrolled in both Introduction to SQL and Data Structures
SELECT StudentID, FirstName, LastName
FROM Students
WHERE StudentID IN (
        SELECT e.StudentID
        FROM Enrollments e
        INNER JOIN Courses c ON e.CourseID = c.CourseID
        WHERE c.CourseName = 'Introduction to SQL'
    )
  AND StudentID IN (
        SELECT e.StudentID
        FROM Enrollments e
        INNER JOIN Courses c ON e.CourseID = c.CourseID
        WHERE c.CourseName = 'Data Structures'
    );

-- 6. Students enrolled in either Introduction to SQL or Data Structures
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- 7. Average credits of all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 8. Maximum salary of Computer Science instructors
SELECT MAX(i.Salary) AS HighestSalary
FROM Instructors i
INNER JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 9. Students enrolled in each department
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c     ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- 10. INNER JOIN: students and their courses
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON e.CourseID = c.CourseID;

-- 11. LEFT JOIN: all students and their courses, if any
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c     ON e.CourseID = c.CourseID;

-- 12. Subquery: students in courses with more than 10 students
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- 13. Year of enrollment
SELECT StudentID, FirstName, EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14. Instructor full name
SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;

-- 15. Running total of enrollments
SELECT EnrollmentDate,
       COUNT(*) AS StudentsThatDay,
       SUM(COUNT(*)) OVER (ORDER BY EnrollmentDate) AS RunningTotal
FROM Enrollments
GROUP BY EnrollmentDate;

-- 16. Senior or Junior students
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;