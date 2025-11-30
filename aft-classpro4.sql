SELECT
    DEPARTMENT_ID,
    COUNT(*) AS "Number of Employees",
    SUM(SALARY) AS "Total Salary"
FROM
    DEPARTMENT
WHERE
    SALARY > 5000 -- Step 1: Filter individual rows
GROUP BY
    DEPARTMENT_ID -- Step 2: Group by department
HAVING
    COUNT(*) > 1 -- Step 4: Filter aggregated groups
ORDER BY
    "Total Salary" DESC; -- Step 5: Sort the final output
