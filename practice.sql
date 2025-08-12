SHOW DATABASES;
USE ORGANIZATION;
SHOW TABLES;
-- show salary colunm;
SELECT SALARY FROM WORKER;
SELECT *FROM worker;
SELECT SALARY,FNAME FROM WORKER;
-- ex of dual table;
SELECT 44+11;
SELECT now();
SELECT UCASE('anant');
SELECT*FROM  WORKER WHERE SALARY>100000;
SELECT * FROM WORKER WHERE DEPARTMENT='HR';
SELECT * FROM WORKER WHERE DEPARTMENT !='HR';
SELECT * FROM WORKER WHERE SALARY BETWEEN 70000 AND 100000;
SELECT * FROM WORKER;
SELECT * FROM WORKER WHERE DEPARTMENT IN('HR','ACCOUNT');
SELECT * FROM WORKER WHERE DEPARTMENT='HR' OR DEPARTMENT='ACCOUNT';
SELECT * FROM WORKER WHERE SALARY IS NULL;
-- WILDCARD
SELECT * FROM WORKER WHERE FNAME LIKE '_____';
-- increasing order of salary
SELECT * FROM WORKER ORDER BY SALARY;
SELECT * FROM WORKER ORDER BY SALARY DESC;
-- gives distint department in worker table;
SELECT distinct DEPARTMENT FROM WORKER;
-- count the no of employeee in a department;
SELECT DEPARTMENT , count(*) FROM WORKER GROUP BY DEPARTMENT;
-- AVG SALARY PER DEPARTMENT
SELECT DEPARTMENT, AVG (salary ) FROM WORKER GROUP BY DEPARTMENT;
-- gives minimum salary in each department
SELECT DEPARTMENT, MIN(SALARY) FROM WORKER GROUP BY DEPARTMENT;
SELECT DEPARTMENT,MAX(SALARY) FROM WORKER GROUP BY DEPARTMENT;
-- GIVES SUM OF SALARY OF EACH DEPARTMENT 
SELECT DEPARTMENT, SUM(SALARY)FROM WORKER GROUP BY DEPARTMENT;
-- GIVES COUNT  OF WORKER IN EACH DEPARTMENT HAVING WORKER GREATER THAN 1; 
SELECT DEPARTMENT, COUNT(DEPARTMENT) FROM WORKER GROUP BY DEPARTMENT HAVING COUNT(DEPARTMENT) >1;

SHOW DATABASES;
CREATE DATABASE TEMP;
USE TEMP;
show TABLES;
CREATE TABLE account(
 id INT PRIMARY KEY,
 name VARCHAR(255) UNIQUE,
 balance INT  NOT NULL  DEFAULT 0
 );
 
 
 -- alter commond for add now column
 ALTER TABLE account add interest float not NULL default 0;
 describe account;
 select * from account;
 -- modiy the column datatype
 ALTER TABLE account MODIFY interest double;
 -- change colunm name
 ALTER TABLE account CHANGE interest saving_inteset double default 0;
 
 -- DROP COLUMN SAVING INTEREST
 ALTER TABLE account  DROP saving_inteset;
 
 -- rename column name
 ALTER TABLE account RENAME TO account_details;
 desc account_details;
 
 CREATE TABLE CUSTOMER( 
 id INT PRIMARY KEY,
  cname VARCHAR(55) ,
  address VARCHAR(225),
  gender varchar(55),
  city  varchar(55),
  pincode integer
  );
 
 INSERT INTO customer ( id, cname,address , gender , city , pincode) values
 (1251, 'Ram kumar','dilbagh nagar', 'M', 'jalandhar', 144002),
 (1300, 'Shayam singh','Ludhiana H.O', 'M', 'Ludhiana', 141001),
 (245, 'Neelabh shukla','ashok, nagar', 'M', 'jalandhar', 144003),
 (210, 'barkha singh','dilbagh nagar', 'F', 'jalandhar', 144002),
 (500, 'Rohan arora','Ludhiana H.O', 'M', 'Ludhiana', 1441001);
 
 desc customer;
 select * from customer;
 -- insert into table with lack of detials;
 INSERT INTO customer (id, cname) values
 (121, 'bob');
 -- now we know other details about bob;
 UPDATE  customer SET address='Mumbai', gender='M',city='new mumbai', pincode=144005 where id=121;
 -- update multiple rows 
 -- we have to apply one query to update whole table data;
 SET SQL_SAFE_UPDATES =0;
 
 -- DELETING PARTICULAR ROW
 DELETE from customer WHERE id=121;
 
 UPDATE customer SET  pincode =206001 where id%2=0;
 -- replace command;
 REPLACE INTO customer (id,gender,city) 
 values(1251,'F','Delhi');
 INSERT INTO accounts( id,name) value
 ( 1, "A");
 SELECT * FROM account;
DROP TABLE account;
 
 
 
 

