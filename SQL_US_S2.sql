-- CREACIÓN DE LAS TABLAS

CREATE DATABASE gestion_academica_universidad;

USE gestion_academica_universidad;

SHOW TABLES;

CREATE TABLE students(

	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(70) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    gender VARCHAR(30) CHECK (gender IN ("MALE", "FEMALE", "OTHER")) NOT NULL,
    DNI VARCHAR(10) UNIQUE NOT NULL,
    career VARCHAR(50) NOT NULL,
    birth_date DATE NOT NULL,
    entry_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    
);

CREATE TABLE teachers(

	id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(70) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    faculty VARCHAR(30) CHECK (faculty IN ("MEDICINE", "LAWS", "ENGINEERING", "ART")) NOT NULL,
	experience INT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE courses(

	id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(60) NOT NULL,
    course_code VARCHAR(10) UNIQUE NOT NULL,
    credits INT NOT NULL,
    year INT NOT NULL,
    semester INT NOT NULL,
	teacher_id INT NOT NULL,
	CONSTRAINT fk_teacher
		FOREIGN KEY (teacher_id)
		REFERENCES teachers(id)
		ON DELETE RESTRICT
		ON UPDATE CASCADE
    
);

CREATE TABLE enrollments(
	id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
	entry_date DATE NOT NULL,
    final_grade DECIMAL(5,2),
	CONSTRAINT fk_student
        FOREIGN KEY (student_id)
        REFERENCES students(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
	CONSTRAINT fk_course
        FOREIGN KEY (course_id)
        REFERENCES courses(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE

);

SHOW TABLES;

-- RELLENAR CON DATOS

INSERT INTO students(name, email, gender, DNI, career, birth_date, entry_date) VALUES
('Carlos Martínez', 'carlos.martinez@uni.edu', 'MALE', '1002345678', 'ENGINEERING', '2002-05-14', '2023-01-15 08:00:00'),
('Laura Gómez', 'laura.gomez@uni.edu', 'FEMALE', '1003456789', 'MEDICINE', '2001-09-22', '2022-08-01 09:30:00'),
('Andrés Ramírez', 'andres.ramirez@uni.edu', 'MALE', '1004567890', 'LAWS', '2003-03-10', '2024-01-20 10:15:00'),
('Sofía Herrera', 'sofia.herrera@uni.edu', 'FEMALE', '1005678901', 'ART', '2002-12-05', '2023-07-05 11:45:00'),
('Valentina Torres', 'valentina.torres@uni.edu', 'OTHER', '1006789012', 'ENGINEERING', '2004-04-18', '2024-02-10 14:20:00');

SELECT * FROM students;

INSERT INTO teachers(name, email, faculty, experience) VALUES
('Alejandro Ruiz', 'alejandro.ruiz@uni.edu', 'ENGINEERING', 12),
('Mariana López', 'mariana.lopez@uni.edu', 'MEDICINE', 8),
('Dr. Felipe Cárdenas', 'felipe.cardenas@uni.edu', 'LAWS', 15);

SELECT * FROM teachers;

UPDATE teachers SET name = "Felipe Cárdenas" WHERE id = 3; 

INSERT INTO courses(name, course_code, credits, year, semester, teacher_id) VALUES
('Database Systems', 'DB101', 4, '2026', '1', 1),
('Human Anatomy', 'MED201', 5, '2026', '1', 2),
('Constitutional Law', 'LAW301', 3, '2026', '2', 3),
('Software Architecture', 'ENG401', 4, '2026', '2', 1);

SELECT * FROM courses;

INSERT INTO enrollments(student_id, course_id, entry_date, final_grade) VALUES
(1, 1, '2026-01-20', 4.5),
(1, 4, '2026-01-20', 4.2),
(2, 2, '2026-01-21', 3.8),
(2, 1, '2026-01-21', 4.0),
(3, 3, '2026-01-22', 4.7),
(4, 2, '2026-01-23', 3.9),
(4, 4, '2026-01-23', 4.3),
(5, 1, '2026-01-24', 4.1);


-- CONSULTAS BASICAS

SELECT
	s.id AS student_id, 
	s.name AS student_name, 
	c.name AS course_name,  
	e.entry_date,
	e.final_grade 
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id ORDER BY s.name ASC;


SELECT
    t.name AS teacher_name,
    c.name AS course_name,
    c.credits
FROM teachers t
JOIN courses c ON c.teacher_id = t.id
WHERE t.experience > 5;

SELECT 
	avg(e.final_grade) AS average_grade,
	c.name AS course_name,
    c.semester AS semester
FROM enrollments e
JOIN courses c ON e.course_id = c.id
GROUP BY c.id, c.name, c.semester;


SELECT
	s.id,
    s.name,
    COUNT(e.course_id) AS total_courses
FROM enrollments e
JOIN students s ON e.student_id = s.id
GROUP BY s.id, s.name
HAVING COUNT(e.course_id) > 1;

ALTER TABLE students
ADD COLUMN academic_status BOOLEAN NOT NULL DEFAULT TRUE;


DELETE FROM teachers WHERE id = 3;


SELECT
	c.course_code AS code,
    c.name AS course,
    COUNT(e.student_id) AS total_studends
FROM courses c
JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.course_code, c.name
HAVING COUNT(e.student_id) > 0;
    

-- SUBCONSULTAS Y FUNCIONES

SELECT 
    s.id,
    s.name,
    AVG(e.final_grade) AS student_average
FROM students s
JOIN enrollments e ON e.student_id = s.id
GROUP BY s.id, s.name
HAVING AVG(e.final_grade) > (
    SELECT AVG(final_grade)
    FROM enrollments
);


SELECT DISTINCT s.career
FROM students s
WHERE s.id IN (
    SELECT e.student_id
    FROM enrollments e
    JOIN courses c ON e.course_id = c.id
    WHERE c.semester >= 2
);

-- CANTIDAD DE ESTUDIANTES POR CARRERA
SELECT 
    career,
    COUNT(*) AS total_students
FROM students
GROUP BY career;

-- TOTAL DE CRÉDITOS POR ESTUDIATE
SELECT 
    s.name,
    SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
GROUP BY s.id, s.name;


-- VISTA DE HISTORIAL ACADÉMICO

CREATE VIEW academic_history AS
SELECT
	s.name AS student,
    c.name AS course,
    t.name AS teacher,
    c.semester,
    e.final_grade
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
JOIN teachers t ON c.teacher_id = t.id;

SELECT * FROM academic_history;


-- ESTO LO ACABO DE APRENDER
-- (ASÍ QUE A PARTIR DE AQUÍ TOCÓ TUTORIAL DE YT Y EMPUJONES DE LA AI)

-- CREAR UN ROL y DARLE PERMISO DE UNA VIEW:

CREATE ROLE academic_reviewer;
DROP ROLE academic_reviewer;

GRANT SELECT ON gestion_academica_universidad.academic_history TO academic_reviwer;

-- DAR PERMISOS Y REVOCARLOS:

GRANT INSERT, UPDATE, DELETE ON gestion_academica_universidad.enrollments TO academic_reviewer;
REVOKE INSERT, UPDATE, DELETE
ON gestion_academica_universidad.enrollments FROM academic_reviewer;


-- TRANSACTION SIMULATOR 2026

-- SALE BIEN:

BEGIN;

UPDATE enrollments SET final_grade = 4.8 WHERE id = 1;

SAVEPOINT flag_1;

UPDATE enrollments SET final_grade = 2.0 WHERE id = 2;

COMMIT;

-- HAY ERROR Y VOLVEMOS AL PRIMER SAVEPOINT:

BEGIN;

UPDATE enrollments SET final_grade = 4.8 WHERE id = 1;

SAVEPOINT flag_1;

UPDATE enrollments SET final_grade = 2.0 WHERE id = 2;

ROLLBACK TO flag_1;

-- SALE MAL Y CANCELAMOS TODO:

BEGIN;

UPDATE enrollments SET final_grade = 4.8 WHERE id = 1;

SAVEPOINT flag_1;

UPDATE enrollments SET final_grade = 2.0 WHERE id = 2;

ROLLBACK;

-- THAT'S ALL...