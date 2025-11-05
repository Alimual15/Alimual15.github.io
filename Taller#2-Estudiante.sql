-- Universidad Politécnica Interamericana de Costa Rica
-- Curso: Lenguajes de IV Generación
-- Taller # 2 - Valor 3%
-- Esquema HR de Oracle Express

-- ============================================================================
-- 1. Consulta que liste el nombre del empleado, código del departamento 
--    y fecha de inicio, ordenando por departamento y fecha de inicio 
--    (el último que entró va de primero)
-- ============================================================================

SELECT 
    first_name || ' ' || last_name AS nombre_empleado,
    department_id AS codigo_departamento,
    hire_date AS fecha_inicio
FROM 
    employees
ORDER BY 
    department_id ASC,
    hire_date DESC;


-- ============================================================================
-- 2. Consulta que muestre nombre y apellido con título "Empleado", 
--    salario, porcentaje de comisión, la comisión y salario total
-- ============================================================================

SELECT 
    first_name || ' ' || last_name AS "Empleado",
    salary AS salario,
    NVL(commission_pct, 0) AS porcentaje_comision,
    NVL(salary * commission_pct, 0) AS comision,
    salary + NVL(salary * commission_pct, 0) AS salario_total
FROM 
    employees;


-- ============================================================================
-- 3. Consulta con código de empleado (alias: código), apellido concatenado 
--    con nombre separados por coma (alias: Nombres), email con dominio 
--    @eisi.ues.edu.sv (alias: email), y número telefónico formateado según 
--    su longitud. Ordenado por código de empleado.
-- ============================================================================

SELECT 
    employee_id AS "código",
    last_name || ', ' || first_name AS "Nombres",
    UPPER(SUBSTR(email, 1, 1)) || LOWER(SUBSTR(email, 2)) || '@eisi.ues.edu.sv' AS "email",
    CASE 
        WHEN LENGTH(phone_number) = 12 THEN 
            '(' || SUBSTR(phone_number, 1, 3) || ')-' || 
            SUBSTR(phone_number, 5, 3) || '-' || 
            SUBSTR(phone_number, 9, 4)
        WHEN LENGTH(phone_number) > 12 THEN 
            '(' || SUBSTR(phone_number, 1, 3) || '-' || 
            SUBSTR(phone_number, 5, 2) || '-' || 
            SUBSTR(phone_number, 8, 4) || '-' || 
            SUBSTR(phone_number, 13) || '-'
        ELSE 
            phone_number
    END AS "telefono"
FROM 
    employees
ORDER BY 
    employee_id;


-- ============================================================================
-- NOTAS ADICIONALES:
-- ============================================================================
-- 
-- Query 1: Ordena primero por department_id ascendente y luego por hire_date
--          descendente para mostrar los últimos contratados primero dentro
--          de cada departamento.
--
-- Query 2: Utiliza NVL para manejar valores NULL en commission_pct y 
--          calcular correctamente la comisión y el salario total.
--
-- Query 3: 
--   - Formatea el email con la primera letra en mayúscula usando UPPER y SUBSTR
--   - Para teléfonos de longitud 12 (formato 515.123.4567): (515)-123-4567
--   - Para teléfonos de longitud mayor (formato 011.44.1344.429268): 
--     (011-44-1344-429268-
--   - Utiliza CASE para aplicar el formato correcto según la longitud
--
-- ============================================================================
