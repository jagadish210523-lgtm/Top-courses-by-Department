## Requirements

- Consider only completed enrollments.
- Calculate the average score for each course.
- Rank courses within each department.
- Rank courses based on average score.
- Highest average score receives rank 1.
- Return the top 2 courses from each department.
- Preserve tied courses.
- Sort the final results by department and rank.

## Approach

1. Remove the existing view if it exists.
2. Create a reusable VIEW containing course performance data.
3. Join courses, departments, and enrollments.
4. Filter for completed enrollments.
5. Calculate the average score for each course.
6. Rank courses within each department using `RANK()`.
7. Filter the VIEW to return ranks 1 and 2.

## SQL Concepts

- Views
- `DROP VIEW IF EXISTS`
- `CREATE VIEW`
- Multiple Table Joins
- `AVG()`
- `GROUP BY`
- Window Functions
- `RANK()`
- `PARTITION BY`
- Filtering Ranked Results
- Analytical Queries
