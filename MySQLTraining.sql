CREATE database mysql;
use mqsql;
Create table Users(user_id INT PRIMARY KEY auto_increment,full_name varchar(100) NOT NULL,email varchar(100) UNIQUE NOT NULL,city varchar(100) NOT NULL ,registration_date Date NOT NULL) ;
desc Users;
CREATE database fsd;
use fsd;
Create table Users(user_id INT PRIMARY KEY auto_increment,full_name varchar(100) NOT NULL,email varchar(100) UNIQUE NOT NULL,city varchar(100) NOT NULL ,registration_date Date NOT NULL) ;
desc Users;
INSERT INTO Users
VALUES (
    1,
    'Laxmi Prasanna',
    'banouthlaxmiprasanna@gmail.com',
    'Hyderabad',
    '2026-07-30'
);
INSERT INTO Users VALUES(2,'Mani Raj','maniraj2006@gmail.com','Agartala','2025-06-30');
INSERT INTO Users VALUES(3,'Vijaya','vijaya@gmail.com','Kodad','2026-07-02');
Insert Into Users Values(4,'Swami','swami@gmail.com','Golthanda','2026-08-01');
Select * from Users;
Select * from Users where datediff(CURDATE(),registration_date)<=30;
Select * from Users ORDER BY registration_date ASC;
Select * from Users ORDER BY registration_date DESC;
Select city,COUNT(*) AS user_count from Users group by city;
Select city,COUNT(*) AS user_count from Users group by city having COUNT(*)>=5;
Select * from Users where full_name like 'L%';
Select * from Users where full_name like '%a';
Select city,COUNT(*) AS user_count from Users group by city having count(*)>1;
Select * from Users WHERE dayofweek(registration_date) IN (1,7);
SELECT *
FROM Users
ORDER BY registration_date ASC
LIMIT 1;
SELECT 
    MONTH(registration_date) AS month,
    COUNT(*) AS user_count
FROM Users
GROUP BY MONTH(registration_date)
ORDER BY MONTH(registration_date);
CREATE TABLE Events (event_id INT PRIMARY KEY AUTO_INCREMENT,title VARCHAR(200) NOT NULL,description TEXT,
city VARCHAR(100) NOT NULL,start_date DATETIME NOT NULL,end_date DATETIME NOT NULL,status ENUM('upcoming', 'completed', 'cancelled'),
organizer_id INT,FOREIGN KEY (organizer_id) REFERENCES Users(user_id));
DESC Events;
INSERT INTO Events
(title, description, city, start_date, end_date, status, organizer_id)
VALUES
('Society Meeting',
'Monthly maintenance review meeting',
'Hyderabad',
'2026-06-05 10:00:00',
'2026-06-05 12:00:00',
'completed',
1);
INSERT INTO Events
(title, description, city, start_date, end_date, status, organizer_id)
VALUES
('Cultural Fest',
'Annual cultural celebration',
'Chennai',
'2026-07-15 09:00:00',
'2026-07-17 18:00:00',
'upcoming',
2);
INSERT INTO Events
(title, description, city, start_date, end_date, status, organizer_id)
VALUES
('Sports Tournament',
'Inter-block sports competition',
'Bangalore',
'2026-08-01 08:00:00',
'2026-08-03 17:00:00',
'upcoming',
4);
INSERT INTO Events
(title, description, city, start_date, end_date, status, organizer_id)
VALUES
('Tree Plantation Drive',
'Community environmental initiative',
'Hyderabad',
'2026-06-20 07:00:00',
'2026-06-20 10:00:00',
'cancelled',
3);
SELECT Events.title,Users.full_name AS organizer_name From Events JOIN Users ON Events.organizer_id = Users.user_id;
SELECT *  From Events   where status="upcoming";
SELECT city, COUNT(*) AS event_count from Events group by city;
SELECT * FROM Events where datediff(end_date, start_date) > 2;
SELECT Events.*
FROM Events
JOIN Users
ON Events.organizer_id = Users.user_id
WHERE Events.status = 'completed'
AND Users.city = 'Hyderabad';