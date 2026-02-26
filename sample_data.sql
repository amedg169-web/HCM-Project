-- =========================
-- SAMPLE DATA
-- =========================

-- Departments
INSERT INTO departments (dept_name, location)
VALUES ('HR', 'Cairo');

INSERT INTO departments (dept_name, location)
VALUES ('IT', 'Alexandria');

-- Employees
INSERT INTO employees (first_name, last_name, email, salary, dept_id)
VALUES ('Ahmed', 'Gamal', 'ahmed@example.com', 8000, 1);

INSERT INTO employees (first_name, last_name, email, salary, dept_id)
VALUES ('Sara', 'Ali', 'sara@example.com', 9000, 2);

-- Attendance
INSERT INTO attendance (emp_id, check_in, check_out, status)
VALUES (1, SYSDATE, SYSDATE + (8/24), 'Present');

COMMIT;