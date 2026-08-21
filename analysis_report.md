# EduTrack — Normalized Schema Analysis Report

---

## INNER JOIN

### 1. Student name, course title, and completion percentage per enrollment

**Result:**

```
| name            | title                  | completion_percentage |
| --------------- | ---------------------- | --------------------- |
| Emily Watson    | Intro to Python        | 85                    |
| Emily Watson    | Web Design Basics      | 60                    |
| Klaus Weber     | Intro to Python        | 92                    |
| Klaus Weber     | Data Analysis with SQL | 78                    |
| Lucia Fernandes | Web Design Basics      | 5                     |
| Lucia Fernandes | Digital Marketing 101  | 3                     |
| Marco Rossi     | Advanced Python        | 95                    |
| Marco Rossi     | Intro to Python        | 88                    |
| Yuki Nakamura   | Data Analysis with SQL | 45                    |
| Yuki Nakamura   | UI/UX Fundamentals     | 0                     |
| Pierre Dubois   | UI/UX Fundamentals     | 0                     |
| Priya Sharma    | Digital Marketing 101  | 70                    |
| Priya Sharma    | Intro to Python        | 55                    |
| Pierre Dubois   | Data Analysis with SQL | 20                    |
| Emily Watson    | Advanced Python        | 40                    |
| Lucia Fernandes | Advanced Python        | 0                     |
```

---

### 2. Students who passed at least one course (name, email, course title)

**Result:**

```
| name         | email                             | title                  |
| ------------ | --------------------------------- | ---------------------- |
| Emily Watson | emily.watson@student.edutrack.com | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Data Analysis with SQL |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Advanced Python        |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Intro to Python        |
| Priya Sharma | priya.sharma@student.edutrack.com | Digital Marketing 101  |
```

---

### 3. Average completion percentage per instructor

**Result:**

```
| instructor_name | round |
| --------------- | ----- |
| Carlos Vega     | 40.0  |
| Lucia Prades    | 36.5  |
| Marta López     | 66.1  |
```

**Notes:**
Noise removal: course with pending instructor filtered out as this course has not yet started.

---

## LEFT JOIN (detecting missing data)

### 4. Students with no enrollments

**Result:**

```
| name          | email                              |
| ------------- | ---------------------------------- |
| Giulia Romano | giulia.romano@student.edutrack.com |
```


---

### 5. Courses with no enrollments

**Result:**

```
| id | title           |
| -- | --------------- |
| 7  | Email Campaigns |
```


---

## Aggregation across tables

### 6. Students enrolled in more than one course (course count per student)

**Result:**

```
| id | name            | count |
| -- | --------------- | ----- |
| 3  | Lucia Fernandes | 3     |
| 5  | Yuki Nakamura   | 2     |
| 4  | Marco Rossi     | 2     |
| 6  | Pierre Dubois   | 2     |
| 2  | Klaus Weber     | 2     |
| 7  | Priya Sharma    | 2     |
| 1  | Emily Watson    | 3     |
```


---

### 7. Total revenue per category (based on course monthly_fee, not enrollments.monthly_fee_paid)

**Result:**

```
| category    | sum    |
| ----------- | ------ |
| Marketing   | 59.98  |
| Programming | 409.93 |
| Design      | 169.96 |
| Data        | 179.97 |
```


---

### 8. Instructor and number of students currently enrolled in their courses

**Result:**

```
| instructor_name    | count |
| ------------------ | ----- |
| Carlos Vega        | 3     |
| Lucia Prades       | 2     |
| Marta López        | 6     |
| Pending assignment | 2     |
```


---

## Data integrity

### 9. Enrollments where student_id does not match any existing student (orphaned records)

**Result:**

```
No rows returned.
```


---

### 10. Enrollments where course_id does not match any existing course (orphaned records)

**Result:**

```
No rows returned.
```