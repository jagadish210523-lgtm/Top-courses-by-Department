CREATE VIEW top_courses AS
SELECT
    c.title AS course_title,
    d.name AS department_name,
    AVG(e.score) AS average_score,
    DENSE_RANK() OVER(PARTITION BY d.name ORDER BY AVG(e.score) DESC) AS course_rank
FROM courses AS c
LEFT JOIN departments AS d
ON d.id = c.department_id
LEFT JOIN enrollments AS e
ON e.course_id = c.id
WHERE e.status = 'completed'
GROUP BY c.title, d.name;
SELECT *
FROM top_courses
WHERE course_rank <= 2;