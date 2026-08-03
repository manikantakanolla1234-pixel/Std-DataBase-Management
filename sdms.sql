create database student_management;
use student_management;
create table Student_details(
Student_ID int Auto_increment primary key,
Student_Name varchar(100),
Student_Address varchar(100),
Attendance Decimal(5,2),
Department varchar(100),
perfomance varchar(50)
);
select *from Student_details;

DELIMITER $$

CREATE PROCEDURE AddStudent(
    IN p_StudentName VARCHAR(100),
    IN p_Address VARCHAR(200),
    IN p_Attendance DECIMAL(5,2),
    in p_Department varchar(100),
    IN p_Performance VARCHAR(50)
)
BEGIN
    INSERT INTO Student_details
    (Student_Name, Student_Address, Attendance, Department, Perfomance)
    VALUES
    (p_StudentName, p_Address, p_Attendance, p_Department, p_Performance);
END $$

DELIMITER ;
call addstudent('manu', 'Nellore', 80, 'CSE', 'Exellent');

DROP PROCEDURE IF EXISTS GetAllStudent;

DELIMITER $$

CREATE PROCEDURE GetAllStudent()
BEGIN
    SELECT * FROM Student_details;
END $$

DELIMITER ;
call getallStudent();

DELIMITER $$

CREATE PROCEDURE UpdateStudent(
    IN p_StudentID INT,
    IN p_StudentName VARCHAR(100),
    IN p_Address VARCHAR(200),
    IN p_Attendance DECIMAL(5,2),
    IN p_Department VARCHAR(100),
    IN p_Performance VARCHAR(20)
)
BEGIN
    UPDATE Student_details
    SET Student_Name = p_StudentName,
        Student_Address = p_Address,
        Department = p_Department,
        Attendance = p_Attendance,
        Perfomance = p_Performance
    WHERE Student_ID = p_StudentID;
END $$

DELIMITER ;

CALL UpdateStudent(1, 'Rishi Kumar', 'Hindupur', 95.00, 'CSE', 'Outstanding');

DELIMITER $$

CREATE PROCEDURE DeleteStudent(
    IN p_StudentID INT
)
BEGIN
    DELETE FROM Student_details
    WHERE Student_ID = p_StudentID;
END $$

DELIMITER ;

CALL DeleteStudent(2);

DELIMITER $$

CREATE PROCEDURE SearchStudent(
    IN p_StudentName VARCHAR(100)
)
BEGIN
    SELECT *FROM Student_details
    WHERE Student_Name LIKE CONCAT('%', p_StudentName, '%');
END $$

DELIMITER ;
CALL SearchStudent('Rishi Kumar');

DELIMITER $$

CREATE PROCEDURE SearchDepartment(
    IN p_Department VARCHAR(100)
)
BEGIN
    SELECT *
    FROM Student_details
    WHERE Department = p_Department;
END $$

DELIMITER ;
CALL SearchDepartment('CSE');

DELIMITER $$

CREATE PROCEDURE AttendanceReport()
BEGIN
    SELECT Student_ID,
           Student_Name,
           Attendance
    FROM Student_details
    ORDER BY Attendance DESC;
END $$

DELIMITER ;
CALL AttendanceReport();

DELIMITER $$

CREATE PROCEDURE DepartmentReport()
BEGIN
    SELECT Department,
           COUNT(*) AS TotalStudents
    FROM Student_details
    GROUP BY Department;
END $$

DELIMITER ;
CALL DepartmentReport();
DELIMITER $$

CREATE PROCEDURE PerformanceReport()
BEGIN
    SELECT Perfomance,
           COUNT(*) AS TotalStudents
    FROM Student_details
    GROUP BY Perfomance;
END $$

DELIMITER ;
CALL PerformanceReport();
select *from Student_details;