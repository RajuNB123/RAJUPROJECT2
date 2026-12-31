CREATE TABLE EMPLOYEE (
    EMP_ID NUMBER(5) PRIMARY KEY,
    EMP_NAME VARCHAR2(30),
    JOB VARCHAR2(20),
    SALARY NUMBER(10,2),
    COMMISSION NUMBER(10,2),
    DEPT_ID NUMBER(5)
);
INSERT INTO EMPLOYEE VALUES
(101, 'RAJ', 'MANAGER', 50000, 5000, 10);

INSERT INTO EMPLOYEE VALUES
(102, 'RAVI', 'CLERK', 20000, NULL, 20);

INSERT INTO EMPLOYEE VALUES
(103, 'KIRAN', 'SALESMAN', 25000, 3000, 30);

INSERT INTO EMPLOYEE VALUES
(104, 'ARUN', 'ANALYST', 35000, NULL, 20);

INSERT INTO EMPLOYEE VALUES
(105, 'MANU', 'DEVELOPER', 40000, 4000, 10);

INSERT INTO EMPLOYEE VALUES
(106, 'SURESH', 'CLERK', 18000, NULL, 30);

COMMIT; 

SELECT
    *
FROM EMPLOYEE;

--nvl  
--its is used to replace the null value with some others value

SELECT EMP_NAME,NVL(COMMISSION,10)FROM employee;
SELECT EMP_NAME,NVL(COMMISSION,20)FROM employee;
SELECT EMP_NAME,NVL(COMMISSION,30)FROM employee;

--nvl2 function 
--it is used to replace notnull value and null value with some other value 

select nvl2(commission,1000,0)FROM EMPLOYEE;
SELECT nvl2(commission,2000,0) from employee;
select nvl2(commission,3000,0)from employee;

--null if
-- it is use to return the null if the  both expressions are same if not it returns the first expressions 

select nullif (commission ,dept_id) from employee;
SELECT* from  employee;

select nullif(3,2)from dual;

select nullif(8,5)from dual;

SELECT* from  employee;

--coalesce
--it is used to return the first notnull value

select coalesce(salary,commission)from employee;
SELECT* from  employee;

