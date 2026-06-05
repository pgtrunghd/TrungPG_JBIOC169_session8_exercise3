CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC
);

CREATE OR REPLACE PROCEDURE adjust_salary(
    p_emp_id INT,
    OUT p_new_salary NUMERIC
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_current_salary NUMERIC;
    v_level INT;
BEGIN
    SELECT salary, job_level INTO v_current_salary, v_level
    FROM employees
    WHERE emp_id = p_emp_id;

    IF v_level = 1 THEN
        p_new_salary := v_current_salary * 1.05;
    ELSEIF v_level = 2 THEN
        p_new_salary := v_current_salary * 1.10;
    ELSEIF v_level = 3 THEN
        p_new_salary := v_current_salary * 1.15;
    ELSE
        p_new_salary := v_current_salary;
    END IF;

    UPDATE employees
    SET salary = p_new_salary
    WHERE emp_id = p_emp_id;
END;
$$;

INSERT INTO employees (emp_name, job_level, salary) VALUES 
('Nguyen Van A', 1, 1000),
('Tran Thi B', 2, 2000),
('Le Van C', 3, 3000),
('Pham Van D', 1, 1500),
('Hoang Thi E', 2, 2500);

DO $$
DECLARE
    p_new_salary NUMERIC;
BEGIN
    CALL adjust_salary(3, p_new_salary);
    SELECT p_new_salary;
    RAISE NOTICE 'Lương mới sau khi cập nhật là: %', p_new_salary;
END $$;
