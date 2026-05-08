CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE department(
de_id int auto_increment primary key,
de_name varchar(100) NOT NULL,
location varchar(100)
);

CREATE TABLE employee(
em_id int auto_increment primary key not null,
em_name varchar(100) not null,
gender int default 1,
birth_date date,
salary decimal(10,2),
de_id int,
foreign key (de_id) references department(de_id)
);



CREATE TABLE project(
pro_id int not null,
pro_name varchar(150) not null,
em_id int,
foreign key (em_id) references employee(em_id),
start_date date default (current_date),
end_date date,
check (end_date <> NULL >= start_date)
);

ALTER TABLE employee
ADD email varchar(100) unique;

ALTER TABLE project
MODIFY pro_name varchar(200) ;

INSERT INTO department
VALUES (NULL, 'IT', 'HN'),
(NULL, 'HR', 'HCM'),
(NULL, 'MARKETING', 'DA NANG');

INSERT INTO employee
VALUES (1,
'Nguyen Van A',
1,
'1990-01-15',
1500,
1,
'a@gmail.com'
),

(2,
'Tran Thi B',
0,
'1995-05-20',
1200,
1,
'b@gmail.com'
),

(3,
'Le Minh C',
1,
'1988-10-10',
2000,
2,
'c@gmail.com'
),

(4,
'Pham Thi D',
0,
'1992-12-05',
1800,
3,
'd@gmail.com'
);

INSERT INTO project
VALUES (101,
'Website Redesign',
1,
'2024-01-01',
'2024-06-01'
),
(102,
'Recruitment System',
3,
'2024-02-01',
'2024-08-01'
),
(
103,
'Marketing Campaign',
4,
'2024-03-01',
NULL
);

UPDATE employee 
SET salary = salary + 200
WHERE de_id = 1;

UPDATE project
SET end_date = '2024-12-31'
WHERE end_date is null;

DELETE FROM project
WHERE (start_date > '2024-02-01');


