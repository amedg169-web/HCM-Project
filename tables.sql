-- =========================
-- HCM TABLES
-- =========================

CREATE TABLE departments (
    dept_id        NUMBER PRIMARY KEY,
    dept_name      VARCHAR2(100) NOT NULL,
    location       VARCHAR2(100)
);

CREATE TABLE employees (
    emp_id         NUMBER PRIMARY KEY,
    first_name     VARCHAR2(100) NOT NULL,
    last_name      VARCHAR2(100) NOT NULL,
    email          VARCHAR2(150) UNIQUE,
    hire_date      DATE DEFAULT SYSDATE,
    salary         NUMBER(10,2),
    dept_id        NUMBER,
    CONSTRAINT fk_emp_dept
        FOREIGN KEY (dept_id)
        REFERENCES departments(dept_id)
);

CREATE TABLE attendance (
    attendance_id  NUMBER PRIMARY KEY,
    emp_id         NUMBER,
    check_in       DATE,
    check_out      DATE,
    status         VARCHAR2(20),
    CONSTRAINT fk_att_emp
        FOREIGN KEY (emp_id)
        REFERENCES employees(emp_id)
);