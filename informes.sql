--Informe 1:
SELECT 
    id_empleado AS IDENTIFICADOR, nom_empleado ||' '|| ap_paterno ||' '|| ap_materno AS "NOMBRE COMPLETO", 
    sueldo_base AS SALARIO,
    bono_jefatura AS BONIFICACION,
    (sueldo_base + bono_jefatura) AS "SALARIO SIMULADO"
    FROM EMPLEADO WHERE activo = 'S' AND bono_jefatura IS NOT NULL
    ORDER BY "SALARIO SIMULADO" DESC, ap_paterno DESC;
    
--Informe 2:
SELECT 
    nom_empleado ||' '|| ap_paterno ||' '|| ap_materno AS EMPLEADO,
    sueldo_base AS SUELDO, (sueldo_base * 0.08) AS "POSIBLE AUMENTO" ,((sueldo_base * 0.08) + sueldo_base) AS "SUELDO SIMULADO"
    FROM EMPLEADO WHERE sueldo_base BETWEEN 550000 AND 800000
    ORDER BY sueldo_base ASC;