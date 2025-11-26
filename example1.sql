CREATE DATABASE EXAMPLEdb;
CREATE TABLE student(student_id VARCHAR(10) NOT NULL PRIMARY KEY ,student_name VARCHAR(15) NOT NULL, age INT NOT NULL, place VARCHAR(15) NOT NULL);
INSERT INTO student(student_id,student_name,age,place) VALUES
('s1','akkhil',20,'tvm'),
('s2','lekshmi',30,'klm'),
('s3','geethu',25,'ekm'),
('s4','anu',21,'chennai'),
('s5','zevin',22,'delhi');
SELECT * FROM student;

CREATE TABLE course(course_id VARCHAR(10) NOT NULL PRIMARY KEY,course_name VARCHAR(15) NOT NULL);
INSERT INTO course(course_id,course_name)VALUES
('c1','software testing'),
('c2','medical coding'),
('c3','python'),
('c4','digital marketing'),
('c5','web development');
SELECT * FROM course;

CREATE TABLE enrolment(enrolment_id VARCHAR(10) NOT NULL PRIMARY KEY, course_id VARCHAR(10) NOT NULL, student_id VARCHAR(10) NOT NULL);
INSERT INTO enrolment(enrolment_id,course_id,student_id)VALUES
('e1','c1','s1'),
('e2','c2','s2'),
('e3','c3','s3'),
('e4','c4','s4'),
('e5','c5','s5');
SELECT * FROM enrolment;

UPDATE student SET place='plkd' WHERE student_id='s1';
SELECT * FROM student;
UPDATE student SET age='30' WHERE student_id='s4';
UPDATE student SET age='15' WHERE student_id='s4';

CREATE TABLE student1 LIKE student;
SELECT * FROM student1;
DELETE FROM student WHERE student_id='s1';
SELECT student_id,student_name FROM student;
SELECT * FROM student WHERE place='ekm';
SELECT * FROM student WHERE age<20;
SELECT DISTINCT place FROM student;
SELECT * FROM student ORDER BY student_name ASC;
SELECT * FROM student ORDER BY age DESC;

ALTER TABLE student ADD contact BIGINT not NULL;
update student SET contact=9846304346 WHERE student_id='s2'; 
ALTER TABLE student DROP COLUMN contact;
DROP TABLE course;
SELECT * FROM course;
TRUNCATE enrolment;
SELECT * FROM enrolment;

SELECT * FROM student ORDER BY student_id DESC LIMIT 2;
SELECT student_name AS first_name FROM student;

SELECT * FROM student WHERE age between 20 AND 30;
SELECT * FROM student WHERE EXISTS(SELECT 1 FROM student s WHERE s.age > 20);
SELECT * FROM student WHERE EXISTS(SELECT age FROM student WHERE age > 50);
SELECT * FROM student WHERE student_name LIKE 'kevin';
SELECT * FROM student WHERE student_name LIKE 'a%';
SELECT * FROM student WHERE student_name LIKE '%i';

SELECT * FROM student WHERE place ='ekm' OR age=20;
SELECT * FROM student WHERE place='ekm' AND age=25;
SELECT COUNT(*) FROM student;
SELECT MAX(age) FROM student;
SELECT MIN(age) FROM student;
SELECT SUM(age) FROM student;
SELECT AVG(age) FROM student;
SELECT student_name FROM student WHERE age= (select MAX(age) FROM student);
SELECT student_name, age FROM student WHERE age=(SELECT MAX(age) FROM student WHERE age < (SELECT MAX(age) FROM student));

CREATE TABLE product(product_id VARCHAR(10) PRIMARY KEY NOT NULL, product_name VARCHAR(15) NOT NULL, price INT NOT NULL);
INSERT INTO product(product_id,product_name,price)VALUES
('p1','pen',20),
('p2','pencil',10),
('p3','notebook',50),
('p4','pen',10),
('p5','pencil',8),
('p6','eraser',20),
('p7','pencil',15);

SELECT * FROM product;
SELECT product_name,MAX(price) FROM product GROUP BY product_name;
SELECT product_name,COUNT(*) FROM product GROUP BY product_name;
SELECT product_name,SUM(price) FROM product GROUP BY product_name;
SELECT CURRENT_TIMESTAMP();

CREATE TABLE country(country_code VARCHAR(5) PRIMARY KEY NOT NULL , country_name VARCHAR(20) NOT NULL );
INSERT INTO country(country_code,country_name)VALUES
('bn','bangladesh'),
('in','india'),
('np','nepal'),
('pk','pakistan'),
('sl','srilanka');
SELECT * FROM country;
CREATE TABLE capital(
capital_id VARCHAR(15) PRIMARY KEY NOT NULL, 
country_code VARCHAR(5),
 capital_name VARCHAR(20) NOT NULL,
 FOREIGN KEY (country_code) REFERENCES country(country_code)
 );
 SELECT * FROM capital;
 ALTER TABLE capital change capital_nmae capital_name VARCHAR(20) NOT null;
 INSERT INTO capital(capital_id,country_code,capital_name)values
 ('c1','in','newdelhi'),
 ('c2','pk','islamabad'),
 ('c3','bn','dhaka'),
 ('c4','np','kathmandu');
 
 SELECT * FROM capital;
 /*inner join */
SELECT COUNTRY.country_name,CAPITAL.capital_name 
FROM COUNTRY 
INNER JOIN CAPITAL 
ON COUNTRY.country_code = CAPITAL.country_code;
  
SELECT country.country_name,capital.capital_name 
FROM country 
LEFT JOIN capital 
ON country.country_code=capital.country_code;
 
 SELECT country.country_name, capital.capital_name
 FROM country
 RIGHT JOIN capital
 ON country.country_code=capital.country_code;
 
 SELECT country.country_name,capital.capital_name
 FROM country
 LEFT JOIN capital
 ON country.country_code=capital.country_code 
 union
 SELECT country.country_name,capital.capital_name
 FROM country
 RIGHT JOIN capital
 ON country.country_code=capital.country_code;
 