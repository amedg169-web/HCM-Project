-- =========================
-- HCM TRIGGERS
-- =========================

CREATE OR REPLACE TRIGGER trg_departments
BEFORE INSERT ON departments
FOR EACH ROW
BEGIN
    :NEW.dept_id := seq_departments.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_employees
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    :NEW.emp_id := seq_employees.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER trg_attendance
BEFORE INSERT ON attendance
FOR EACH ROW
BEGIN
    :NEW.attendance_id := seq_attendance.NEXTVAL;
END;
/