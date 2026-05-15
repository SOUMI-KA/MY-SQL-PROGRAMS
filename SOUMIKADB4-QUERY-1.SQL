   CREATE DATABASE SOUMIKADB4;
   USE SOUMIKADB4;
    CREATE TABLE students
 (
     id INT AUTO_INCREMENT UNIQUE NOT NULL,  -- auto serial num.
     rollno INT PRIMARY KEY,  -- no duplicates no empty null.
     stdname VARCHAR(25) NOT NULL,
     gender CHAR(1) NOT NULL,
     course VARCHAR(20) DEFAULT 'BCA', -- AUTOMATIC INSERT
     course_group VARCHAR (30),
     joindate DATE DEFAULT(CURRENT_DATE),  -- AUTOMATIC INSERT
     fee DECIMAL(10,2) CHECK(FEE>=50000 AND FEE<100000),
     discountper DECIMAL (4,2) DEFAULT 10.0,  -- AUTOMATIC INSERT
     discountAmt DECIMAL(10,2) GENERATED ALWAYS AS (FEE*discountper/100),
     tolfee DECIMAL (10,2) GENERATED ALWAYS AS (FEE-discountAmt)  
 );   
-- GENERATED ALWAYS AS (ARITHEMATIC EXPRESSIONS)
-- IS USED TO AUTOMATICALLY CALCULATE COL VALUES AND INSERT CALCULATED RESULT.

SELECT * FROM STUDENTS;

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9391,'SOUMIKA','F','BCA','ARTIFICIAL INTELLIGENCE','2023-08-04',50000,15);

INSERT INTO STUDENTS(rollno,stdname,gender,course_group,fee)
VALUES(9392,'SONY','F','MATHS',50000);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9393,'GOWRI SHANKAR','M','BCA','DATA SCIENCE','2023-08-04',55000,5);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9394,'KAVYA SREE','F','BCOM','COMPUTERS','2024-09-06',60000,15);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9395,'SWARNA','F','BCOM','COMPUTERS','2022-03-04',65000,10);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1231,'GREESHU','F','BSC','MATHEMATICS','2024-10-04',70000,20);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1232,'MOUNIKA','F','BSC','MATHEMATICS','2023-07-10',65000,10);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1233,'DEEPIKA','F','BTECH','ARTIFICIAL INTELLIGENCE','2021-08-09',75000,15);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1234,'SARATH','M','BTECH','CSC','2022-06-09',80000,20);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1235,'SUNNY','M','BTECH','ECE','2023-09-19',80000,20);

 SELECT * FROM STUDENTS ORDER BY ID ASC;
  
   -- PROCEDURES--
-- STORED PROCEDURE (SP) : PREDEFINED DB OBJECT THAT CONTAINS SQL COMMANDS/QUERIES
-- SP PROVIDES REUSABILITY
-- SP WILL BE EXECUTED WHEN IT IS CALLEDD EXPLICITLY(DIRECT GA).
-- THE DEFAULT STATEMENT TERMINATOR IS SEMICOLON;
-- DELIMITER $$ IS USED TO CHANGE THE STATEMENT TERMINATOR ; TEMPORARILY.
-- SO MYSQL CAN CORRECTLY PARSE & EXECUTE MULTIPLE SQL COMMANDS IN SP OR FN.
USE SOUMIKADB4;

-- STEP 1--
-- 1 HOW TO CREATE A PROCEDURE?
-- CHANGE SQL COMMAND TERMINATOR TO $ TEMPORARILY
-- DEFINE A PROCEDURE TO ALL STUDENTS
DELIMITER $$
CREATE PROCEDURE ShowAllStudents()
BEGIN
     -- SQL COMMANDS .....OR STATEMENTS.....
     SELECT * FROM STUDENTS;
END $$
DELIMITER ;

-- RESET SQL COMMAND TERMINATOR TO:     
     
-- 2 : HOW TO CALL /EXECUTE SP?
CALL SHOWALLSTUDENTS();

-- DEFINE A SP TO DISPLAY STUDENT DETAILS OF A GIVEN ROLLNO?
DELIMITER $$
CREATE PROCEDURE ShowStudentsDATAByID(IN p_ROLLNO INT)
BEGIN
     -- SQL COMMANDS .....OR STATEMENTS.....
     SELECT * FROM STUDENTS WHERE ROLLNO = p_ROLLNO;
END $$
DELIMITER ;
-- RESET SQL COMMAND TERMINATOR TO:     
     
-- 2 : HOW TO CALL /EXECUTE SP?
CALL ShowStudentsDATAByID(9393);

DROP PROCEDURE ShowStudentsDATAByID;


-- STEP 3 --
-- sp procedure 3 to read input rollno and new fee  then update old fee

DELIMITER $$

CREATE PROCEDURE update_fee(
    IN p_roll INT,
    IN p_fee DECIMAL(10,2)
)
BEGIN
    UPDATE students
    SET fee = p_fee
    WHERE rollno = p_roll;
END $$

DELIMITER ;

-- call / execute sp
CALL update_fee(9391, 70000);

-- STEP 4 --
-- sp delete a student based on given rollno

DELIMITER $$

CREATE PROCEDURE delete_student(IN p_roll INT)
BEGIN
    DELETE FROM students
    WHERE rollno = p_roll;
END $$

DELIMITER ;

--  call / execute sp
CALL delete_student(9391);


-- STEP 5 --
-- sp insert  new student 

DELIMITER $$

CREATE PROCEDURE add_student(
    IN p_roll INT,
    IN p_name VARCHAR(25),
    IN p_gender CHAR(1),
    IN p_course VARCHAR(20),
    IN p_group VARCHAR(30),
    IN p_date DATE,
    IN p_fee DECIMAL(10,2),
    IN p_discount DECIMAL(4,2)
)
BEGIN
    INSERT INTO students
    (rollno, stdname, gender, course, course_group, joindate, fee, discountPer)
    VALUES
    (p_roll, p_name, p_gender, p_course, p_group, p_date, p_fee, p_discount);
END $$

DELIMITER ;

-- call / execute sp
CALL add_student(2001,'ROBERT','M','BCA','AI','2024-01-01',60000,10);

SELECT * FROM STUDENTS ORDER BY ID ASC ;



-- FUNCTIONS--
-- CREATING & EXECTUING MySQL FUNCTION
-- FUNCTION MUST RETURN VALUE

-- 1 CREATE A FN TO READ/INPUT NAME AND AND RETURN MSG?
DELIMITER $$
CREATE FUNCTION fn_Hi(p_name VARCHAR(20))
RETURNS VARCHAR(100) -- indicates return type
DETERMINISTIC -- Tells to MySQL to return same o/p for same i/p
BEGIN
	-- DECLARE LOCAL VARIABLES..
    -- OTHER SQL STATEMENTS..
		DECLARE msg VARCHAR(100);
        SET msg = 	CONCAT('H!!', ' ', p_name);
        RETURN msg;
END $$
DELIMITER ;

-- CALL/EXECUTE THE FN. ** fn should/can be called within SELECT Query.
SET @p_name := 'SOUMIKA';
SELECT Fn_Hi(@p_name);


-- 2 CREATE A FUNCTION TO READ/INPUT ROLLNO AND RETURN FEE ?
DELIMITER $$
CREATE FUNCTION get_StdFee(p_roll INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE f DECIMAL(10,2);
    SELECT fee INTO f FROM students WHERE rollno = p_roll;
    RETURN f;  -- compulsory
END;
DELIMITER;
-- CALL/EXECUTE FUNCTION
SET @rollno=9393;
SELECT get_StdFee(@rollno);

-- 3 DEFINE A FUNCTION TO Count Students by Course

DELIMITER $$
CREATE FUNCTION get_StudentCountByCourse(p_course VARCHAR(20))
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total FROM students WHERE course = p_course;
    RETURN total;
END $$
DELIMITER ;

-- CALL/EXECUTE FUNCTION
SET @p_course='BCA';
SELECT get_StudentCountByCourse(@p_course);









