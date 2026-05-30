-- create TABLE students (
--     student_id SERIAL PRIMARY KEY,
--     student_name VARCHAR(50) NOT NULL,
--     age INT,
--     course VARCHAR(50)
-- );

-- create table exam_scores (
--     score_id SERIAL PRIMARY KEY,
--     student_id INT, 
--     subject VARCHAR(50),
--     score INT,
--     FOREIGN KEY (student_id) REFERENCES students(student_id)
-- );

-- create table projects (
--     project_id SERIAL PRIMARY KEY,
--     student_id INT,
--     project_name VARCHAR(50),
--     status VARCHAR(50),
--     FOREIGN KEY (student_id) REFERENCES students(student_id)
-- );

-- insert into students (student_name, age, course) values
-- ('Alice Johnson', 20, 'Computer Science'),
-- ('Bob Smith', 22, 'Mathematics'),
-- ('Charlie Brown', 21, 'Physics'),
-- ('Diana Prince', 19, 'Chemistry'),
-- ('Eve Wilson', 23, 'Biology');


-- insert into exam_scores (student_id, subject, score) values
-- (1, 'Calculus', 85),
-- (1, 'Physics', 90),
-- (2, 'Calculus', 78),
-- (2, 'Chemistry', 88),
-- (3, 'Physics', 92),
-- (3, 'Chemistry', 85),
-- (4, 'Biology', 95),
-- (4, 'Chemistry', 89),
-- (5, 'Biology', 78),
-- (5, 'Mathematics', 82);

-- insert into projects (student_id, project_name, status) values
-- (1, 'AI Chatbot', 'Completed'),
-- (1, 'Web Application', 'In Progress'),
-- (2, 'Data Analysis', 'Completed'),
-- (3, 'Mobile App', 'Completed'),
-- (4, 'Machine Learning Model', 'In Progress'),
-- (5, 'Database Design', 'Completed');

-- sub query

SELECT AVG(score) as class_average FROM exam_scores;

SELECT 
    s.student_name,
    s.course as student_course,
    e.score
FROM exam_scores as e
INNER JOIN students as s ON s.student_id = e.student_id
WHERE e.score < (
    SELECT AVG(score) as class_average FROM exam_scores
);

