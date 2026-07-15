-- ==========================================
-- Create Database
-- ==========================================
CREATE DATABASE Employee_Attendance_DB;
USE Employee_Attendance_DB;

-- ==========================================
-- Create Department Table
-- ==========================================
CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

-- ==========================================
-- Create Employee Table
-- ==========================================
CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(100),
    Gender VARCHAR(10),
    DOB DATE,
    Phone VARCHAR(15),
    Email VARCHAR(100),
    Address VARCHAR(200),
    Hire_Date DATE,
    Salary DECIMAL(10,2),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

-- ==========================================
-- Create Attendance Table
-- ==========================================
CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Emp_ID INT,
    Attendance_Date DATE,
    Check_In TIME,
    Check_Out TIME,
    Status VARCHAR(20),
    FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID)
);

-- ==========================================
-- Create Leave_Request Table
-- ==========================================
CREATE TABLE Leave_Request (
    Leave_ID INT PRIMARY KEY,
    Emp_ID INT,
    Leave_Type VARCHAR(50),
    Start_Date DATE,
    End_Date DATE,
    Reason VARCHAR(200),
    Status VARCHAR(20),
    FOREIGN KEY (Emp_ID) REFERENCES Employee(Emp_ID)
);

-- ==========================================
-- Insert Department Data
-- ==========================================
INSERT INTO Department VALUES
(101,'HR'),
(102,'IT'),
(103,'Finance'),
(104,'Marketing');

-- ==========================================
-- Insert Employee Data
-- ==========================================
INSERT INTO Employee VALUES
(1,'Rahul Sharma','Male','2000-02-15','9876543210',
'rahul@gmail.com','Delhi','2023-01-10',45000,102),

(2,'Priya Singh','Female','1999-06-12','9876543211',
'priya@gmail.com','Noida','2022-08-15',42000,101),

(3,'Aman Kumar','Male','1998-09-20','9876543212',
'aman@gmail.com','Gurgaon','2024-02-01',50000,103);

-- ==========================================
-- Insert Attendance Data
-- ==========================================
INSERT INTO Attendance VALUES
(1,1,'2026-07-01','09:00:00','18:00:00','Present'),

(2,2,'2026-07-01','09:15:00','18:05:00','Present'),

(3,3,'2026-07-01',NULL,NULL,'Absent');

-- ==========================================
-- Insert Leave Request Data
-- ==========================================
INSERT INTO Leave_Request VALUES
(1,1,'Casual Leave','2026-07-10','2026-07-12',
'Family Function','Approved'),

(2,2,'Sick Leave','2026-07-15','2026-07-16',
'Fever','Pending');

-- ==========================================
-- Display All Employees
-- ==========================================
SELECT * FROM Employee;

-- ==========================================
-- Display Departments
-- ==========================================
SELECT * FROM Department;

-- ==========================================
-- Employee Name with Department
-- ==========================================
SELECT
e.Emp_Name,
d.Dept_Name
FROM Employee e
JOIN Department d
ON e.Dept_ID = d.Dept_ID;

-- ==========================================
-- Present Employees
-- ==========================================
SELECT *
FROM Attendance
WHERE Status = 'Present';

-- ==========================================
-- Absent Employees
-- ==========================================
SELECT *
FROM Attendance
WHERE Status = 'Absent';

-- ==========================================
-- Total Employees in Each Department
-- ==========================================
SELECT
Dept_ID,
COUNT(*) AS Total_Employees
FROM Employee
GROUP BY Dept_ID;

-- ==========================================
-- Attendance Percentage
-- ==========================================
SELECT
Emp_ID,
COUNT(CASE WHEN Status='Present' THEN 1 END) * 100.0 /
COUNT(*) AS Attendance_Percentage
FROM Attendance
GROUP BY Emp_ID;

-- ==========================================
-- Monthly Attendance Report
-- ==========================================
SELECT
Emp_ID,
MONTH(Attendance_Date) AS Month,
COUNT(*) AS Total_Days,
SUM(CASE WHEN Status='Present' THEN 1 ELSE 0 END) AS Present_Days,
SUM(CASE WHEN Status='Absent' THEN 1 ELSE 0 END) AS Absent_Days
FROM Attendance
GROUP BY Emp_ID, MONTH(Attendance_Date);

-- ==========================================
-- Employee Leave Details
-- ==========================================
SELECT
e.Emp_Name,
l.Leave_Type,
l.Start_Date,
l.End_Date,
l.Status
FROM Employee e
JOIN Leave_Request l
ON e.Emp_ID = l.Emp_ID;

-- ==========================================
-- Highest Paid Employee
-- ==========================================
SELECT *
FROM Employee
ORDER BY Salary DESC
LIMIT 1;