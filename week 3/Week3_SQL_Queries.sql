-- Week 3 Workshop
-- Student Learning Resource Platform (LearnSpace)
-- Database: np02cs4a250006

-- 1. Display all courses
SELECT * FROM courses;

-- 2. Display all resources
SELECT * FROM resources;

-- 3. INNER JOIN
SELECT
    r.title AS ResourceName,
    c.title AS CourseName
FROM resources r
INNER JOIN courses c
    ON r.course_id = c.course_id;

-- 4. LEFT JOIN
SELECT
    c.title AS CourseName,
    r.title AS ResourceName
FROM courses c
LEFT JOIN resources r
    ON c.course_id = r.course_id;

-- 5. Create a view
CREATE OR REPLACE VIEW week3_course_resource_view AS
SELECT
    c.course_id,
    c.title AS CourseName,
    r.resource_id,
    r.title AS ResourceName
FROM courses c
LEFT JOIN resources r
    ON c.course_id = r.course_id;

-- 6. Display the view
SELECT * FROM week3_course_resource_view;

-- 7. GROUP BY and COUNT
SELECT
    c.course_id,
    c.title AS CourseName,
    COUNT(r.resource_id) AS TotalResources
FROM courses c
LEFT JOIN resources r
    ON c.course_id = r.course_id
GROUP BY c.course_id, c.title;

-- 8. Common Table Expression (CTE)
WITH ResourceCounts AS (
    SELECT
        course_id,
        COUNT(resource_id) AS TotalResources
    FROM resources
    GROUP BY course_id
)
SELECT
    c.title AS CourseName,
    COALESCE(rc.TotalResources, 0) AS TotalResources
FROM courses c
LEFT JOIN ResourceCounts rc
    ON c.course_id = rc.course_id;
