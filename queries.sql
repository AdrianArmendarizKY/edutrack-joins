-- ============================================================
-- EduTrack v2 — queries.sql
-- Normalized schema: students, courses, enrollments
-- ============================================================


-- ------------------------------------------------------------
-- INNER JOIN
-- ------------------------------------------------------------

-- 1. Student name, course title, and completion percentage per enrollment

SELECT students.name, courses.title, enrollments.completion_percentage
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.id
INNER JOIN courses ON enrollments.course_id = courses.id

-- 2. Students who passed at least one course (name, email, course title)

SELECT students.name, students.email, courses.title
FROM enrollments
INNER JOIN students ON enrollments.student_id = students.id
INNER JOIN courses ON enrollments.course_id = courses.id
WHERE enrollments.passed = TRUE

-- 3. Average completion percentage per instructor

SELECT courses.instructor_name, ROUND(AVG(enrollments.completion_percentage), 1)
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.id
WHERE courses.instructor_name != 'Pending assignment'
GROUP BY courses.instructor_name

-- ------------------------------------------------------------
-- LEFT JOIN (detecting missing data)
-- ------------------------------------------------------------

-- 4. Students with no enrollments

SELECT students.name, students.email
FROM students
LEFT JOIN enrollments ON students.id = enrollments.student_id
WHERE enrollments.id IS NULL

-- 5. Courses with no enrollments

SELECT courses.id, courses.title
FROM courses
LEFT JOIN enrollments ON courses.id = enrollments.course_id
WHERE enrollments.id IS NULL

-- ------------------------------------------------------------
-- Aggregation across tables
-- ------------------------------------------------------------

-- 6. Students enrolled in more than one course (course count per student)

SELECT students.id, students.name, COUNT(enrollments.course_id)
FROM students
INNER JOIN enrollments ON students.id = enrollments.student_id
GROUP BY students.id, students.name
HAVING COUNT(enrollments.course_id) > 1

-- 7. Total revenue per category (based on courses.monthly_fee, not enrollments.monthly_fee_paid)

SELECT courses.category, SUM(courses.monthly_fee)
FROM enrollments
INNER JOIN courses ON enrollments.course_id = courses.id
GROUP BY courses.category

-- 8. Instructor and number of students currently enrolled in their courses

SELECT courses.instructor_name, COUNT(DISTINCT enrollments.student_id)
FROM courses
LEFT JOIN enrollments ON courses.id = enrollments.course_id
GROUP BY courses.instructor_name

-- ------------------------------------------------------------
-- Data integrity
-- ------------------------------------------------------------

-- 9. Enrollments where student_id does not match any existing student (orphaned records)

SELECT enrollments.id
FROM enrollments
LEFT JOIN students ON enrollments.student_id = students.id
WHERE students.id IS NULL

-- 10. Enrollments where course_id does not match any existing course (orphaned records)

SELECT enrollments.id
FROM enrollments
LEFT JOIN courses ON enrollments.course_id = courses.id
WHERE courses.id IS NULL