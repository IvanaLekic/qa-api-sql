SHOW DATABASES;
CREATE DATABASE vezba;
SHOW DATABASES;
CREATE SCHEMA vezba1;
SHOW DATABASES;
USE vezba1;
CREATE TABLE city(
city_id INT NOT NULL PRIMARY KEY auto_increment,
ptt INT,
city_name varchar(100) UNIQUE
);
SHOW TABLES IN vezba1;
DESCRIBE city;
INSERT INTO city
VALUES(NULL, 21000, 'Novi sad');
INSERT INTO city
VALUES(NULL, 11000, 'Beograd');
INSERT INTO city(ptt, city_name)
VALUES( 31000, 'Uzice');
INSERT INTO city
VALUES(NULL, 23000, 'Zrenjanin');
DELETE FROM city
WHERE city_id>=4;
INSERT INTO city
VALUES(NULL, 26000, 'Pancevo');
INSERT INTO city
VALUES(NULL, 23000, 'Kikinda');
SELECT * FROM city
WHERE city_id IN (1,3);
UPDATE city 
SET ptt=23300
WHERE city_name = 'Kikinda';
SELECT * FROM city
WHERE ptt <= 31000 AND city_name <> 'Beograd'
ORDER BY city_id DESC;
SELECT MIN(ptt) FROM city;
TRUNCATE city;
DROP TABLE city;
DROP SCHEMA vezba;
DROP DATABASE vezba1;











