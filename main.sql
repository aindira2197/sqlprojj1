CREATE TABLE students (
    id INT,
    name VARCHAR(50)
);

CREATE TABLE enrollments (
    id INT,
    student_id INT,
    course VARCHAR(50)
);

INSERT INTO students VALUES
(1,'Ali'),(2,'Vali');

INSERT INTO enrollments VALUES
(1,1,'Python'),
(2,1,'Java'),
(3,1,'C++'),
(4,2,'Python');

SELECT s.name, COUNT(e.course) AS total_courses
FROM students s
INNER JOIN enrollments e ON s.id = e.student_id
GROUP BY s.name
HAVING COUNT(e.course) > 2;
