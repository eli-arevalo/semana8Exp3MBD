--CASO 3: Poblamiento del modelo

--Borramos sequencias
--DROP SEQUENCE seq_salud;
--DROP SEQUENCE seq_empleado;

--Creación de secuencias
CREATE SEQUENCE seq_salud
    START WITH 2050
    MINVALUE 2050
    NOMAXVALUE
    INCREMENT BY 10
    NOCYCLE;
    
CREATE SEQUENCE seq_empleado
    START WITH 750
    MINVALUE 750
    NOMAXVALUE
    INCREMENT BY 3
    NOCYCLE;
    
--Poblamiento de tablas
-- 1.Tablas "Independientes" 
-- REGIÓN, MEDIO_PAGO, AFP, SALUD
-- 2.Tablas "Dependientes" (ya que tienen FK)
-- EMPLEADO, VENTA

--Tabla REGION
INSERT INTO REGION (id_region, nom_region) VALUES(1, 'Región Metropolitana');
INSERT INTO REGION (id_region, nom_region) VALUES(2, 'Valparaíso');
INSERT INTO REGION (id_region, nom_region) VALUES(3, 'Biobío');
INSERT INTO REGION (id_region, nom_region) VALUES(4, 'Los Lagos');

--Tabla MEDIO_PAGO
INSERT INTO MEDIO_PAGO (id_mpago, nom_mpago) VALUES (11,'Efectivo');
INSERT INTO MEDIO_PAGO (id_mpago, nom_mpago) VALUES (12,'Tarjeta Débito');
INSERT INTO MEDIO_PAGO (id_mpago, nom_mpago) VALUES (13,'Tarjeta Crédito');
INSERT INTO MEDIO_PAGO (id_mpago, nom_mpago) VALUES (14,'Cheque');

--Tabla AFP
INSERT INTO AFP (nom_afp) VALUES('Hábitat');
INSERT INTO AFP (nom_afp) VALUES('Cuprum');
INSERT INTO AFP (nom_afp) VALUES('Provida');
INSERT INTO AFP (nom_afp) VALUES('PlanVital');

--Tabla SALUD
INSERT INTO SALUD VALUES (seq_salud.NEXTVAL,'Fonasa');
INSERT INTO SALUD VALUES (seq_salud.NEXTVAL,'Isapre Colmena');
INSERT INTO SALUD VALUES (seq_salud.NEXTVAL,'Isapre Banmédicaa');
INSERT INTO SALUD VALUES (seq_salud.NEXTVAL,'Isapre Cruz Blanca');

--Tabla EMPLEADO
INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'11111111-1','Marcela','González','Pérez',TO_DATE('15-03-2022','DD-MM-YYYY'),950000,80000,'S','Administrativo',NULL,2050,210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'22222222-2','José','Muñoz','Ramírez',TO_DATE('10-07-2021','DD-MM-YYYY'),900000,75000,'S','Administrativo',NULL,2060,216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'33333333-3','Verónica','Soto','Alarcón',TO_DATE('05-01-2020','DD-MM-YYYY'),880000,70000,'S','Vendedor',NULL,2060,228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'44444444-4','Luis','Reyes','Fuentes',TO_DATE('01-04-2023','DD-MM-YYYY'),560000,NULL,'S','Vendedor',NULL,2070,228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'55555555-5','Claudia','Fernández','Lagos',TO_DATE('15-04-2023','DD-MM-YYYY'),600000,NULL,'S','Vendedor',NULL,2070,216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'66666666-6','Carlos','Navarro','Vega',TO_DATE('01-05-2023','DD-MM-YYYY'),610000,NULL,'S','Administrativo',NULL,2060,210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'77777777-7','Javiera','Pino','Rojas',TO_DATE('10-05-2023','DD-MM-YYYY'),650000,NULL,'S','Administrativo',NULL,2050,210);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'88888888-8','Diego','Mella','Contreras',TO_DATE('12-05-2023','DD-MM-YYYY'),620000,NULL,'S','Vendedor',NULL,2060,216);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'99999999-9','Fernanda','Salas','Herrera',TO_DATE('18-05-2023','DD-MM-YYYY'),570000,NULL,'S','Vendedor',NULL,2070,228);

INSERT INTO EMPLEADO (id_empleado, rut_empleado, nom_empleado, ap_paterno, ap_materno, fecha_contrat, sueldo_base, bono_jefatura, activo, tipo_empleado, cod_empleado, cod_salud, cod_afp)
VALUES (seq_empleado.NEXTVAL,'10101010-0','Tomás','Vidal','Espinoza',TO_DATE('01-06-2023','DD-MM-YYYY'),530000,NULL,'S','Vendedor',NULL,2050,222);
    
--Tabla VENTA
INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (TO_DATE('12-05-2023', 'DD-MM-YYYY'),'225990','12','771');
INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (TO_DATE('23-10-2023', 'DD-MM-YYYY'),'524990','13','777');
INSERT INTO VENTA (fecha_venta, total_venta, cod_mpago, cod_empleado) VALUES (TO_DATE('17-02-2023', 'DD-MM-YYYY'),'466990','11','759');