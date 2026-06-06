// Mostra el usuario conectado 
SELECT USER FROM dual;

//Indices disponibles en la tablas employes y departments
SELECT index_name, table_name, uniqueness,status
FROM user_indexes
WHERE table_name IN ('EMPLOYEES', 'DEPARTMENTS')
ORDER BY table_name, index_name;

// consulta de restricciones
SELECT constraint_name,
       constraint_type,
       table_name,
       status
FROM user_constraints
WHERE table_name IN ('EMPLOYEES', 'DEPARTMENTS')
ORDER BY table_name;

// comando para deshabilitar 

ALTER TABLE departments DISABLE CONSTRAINT dept_mgr_fk;
ALTER TABLE employees DISABLE CONSTRAINT emp_manager_fk;
ALTER TABLE job_history DISABLE CONSTRAINT jhist_emp_fk;
ALTER TABLE employees DISABLE CONSTRAINT emp_emp_id_pk;
ALTER TABLE employees DISABLE CONSTRAINT emp_dept_fk;
ALTER TABLE job_history DISABLE CONSTRAINT jhist_dept_fk;
ALTER TABLE departments DISABLE CONSTRAINT dept_id_pk;


// verifica que  esta desactivo
SELECT constraint_name,
       table_name,
       status
FROM user_constraints
WHERE table_name IN ('EMPLOYEES', 'DEPARTMENTS');

//Insertar duplicados 
INSERT INTO departments (department_id, department_name)
VALUES (10, 'Duplicated Department');

//
INSERT INTO employees (employee_id, last_name, email, hire_date, job_id, department_id)
VALUES (999, 'Test', 'TEST@TEST', SYSDATE, 'NOJOB', 999);

//establecer de nuevo las restricciones 
ALTER TABLE departments ENABLE CONSTRAINT dept_id_pk;
ALTER TABLE departments ENABLE CONSTRAINT dept_loc_fk;
ALTER TABLE employees ENABLE CONSTRAINT emp_emp_id_pk;
ALTER TABLE employees ENABLE CONSTRAINT emp_dept_fk;
ALTER TABLE employees ENABLE CONSTRAINT emp_job_fk;
ALTER TABLE employees ENABLE CONSTRAINT emp_manager_fk;
ALTER TABLE departments ENABLE CONSTRAINT dept_mgr_fk;

----------------------------------------------------------------------------------------------

//crear una tabla DEPARTAMENTS2 

CREATE TABLE departments2 AS
SELECT * FROM departments;

SELECT * FROM departments2 

//Insetar tres tuplas en la tabla 
INSERT INTO departments2
VALUES (300, 'SISTEMAS', NULL, 1700);

INSERT INTO departments2
VALUES (301, 'CALIDAD', NULL, 1700);

INSERT INTO departments2
VALUES (302, 'DESARROLLO', NULL, 1700);

COMMIT;

//verificar
SELECT *
FROM departments2
WHERE department_id >= 300;

// cerra sesion
EXIT;

//consultar la tabla departments2
SELECT * FROM departments2;

//Crear un bloque anonimo 

SET SERVEROUTPUT ON;

BEGIN
   DBMS_OUTPUT.PUT_LINE('Inicio de la transacción');

   INSERT INTO departments2
   VALUES (303, 'PRUEBAS', NULL, 1700);

   COMMIT;

   DBMS_OUTPUT.PUT_LINE('Fin de la transacción');
END;
/
// verificacion 
SELECT *
FROM departments2
WHERE department_id = 303;


// Supongamos que se inserta un nuevo departamento:
INSERT INTO departments2
VALUES (400, 'RECURSOS HUMANOS', NULL, 1700);

//
ROLLBACK;

SELECT *
FROM departments2
WHERE department_id = 400;

//Qué son los archivos Redo en Oracle
INSERT INTO departments2
VALUES (500, 'AUDITORIA', NULL, 1700);

COMMIT;

// consulta para verificar el modo de la base de datos 
SELECT USER FROM dual;

SELECT log_mode
FROM v$database;