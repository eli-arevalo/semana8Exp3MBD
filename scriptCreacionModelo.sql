-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-10-01 14:53:54 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

--DROP TABLE DETALLE_VENTA CASCADE CONSTRAINTS;
--DROP TABLE VENTA CASCADE CONSTRAINTS;
--DROP TABLE VENDEDOR CASCADE CONSTRAINTS;
--DROP TABLE ADMINISTRATIVO CASCADE CONSTRAINTS;
--DROP TABLE EMPLEADO CASCADE CONSTRAINTS;
--DROP TABLE PRODUCTO CASCADE CONSTRAINTS;
--DROP TABLE PROVEEDOR CASCADE CONSTRAINTS;
--DROP TABLE COMUNA CASCADE CONSTRAINTS;
--DROP TABLE AFP CASCADE CONSTRAINTS;
--DROP TABLE SALUD CASCADE CONSTRAINTS;
--DROP TABLE CATEGORIA CASCADE CONSTRAINTS;
--DROP TABLE MARCA CASCADE CONSTRAINTS;
--DROP TABLE REGION CASCADE CONSTRAINTS;
--DROP TABLE MEDIO_PAGO CASCADE CONSTRAINTS;

CREATE TABLE ADMINISTRATIVO 
    ( 
     id_empleado NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE ADMINISTRATIVO 
    ADD CONSTRAINT ADMINISTRATIVO_PK PRIMARY KEY ( id_empleado ) ;

CREATE TABLE AFP 
    ( 
     id_afp  NUMBER (5) GENERATED ALWAYS AS IDENTITY
     START WITH 210
     MINVALUE 210
     NOMAXVALUE
     INCREMENT BY 6
     NOT NULL,
     nom_afp VARCHAR2 (255)  NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT AFP_PK PRIMARY KEY ( id_afp ) ;

CREATE TABLE CATEGORIA 
    ( 
     id_cat  NUMBER (3)  NOT NULL , 
     nom_cat VARCHAR2 (255)  NOT NULL 
    ) 
;

ALTER TABLE CATEGORIA 
    ADD CONSTRAINT CATEGORIA_PK PRIMARY KEY ( id_cat ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna  NUMBER (4)  NOT NULL , 
     nom_comuna VARCHAR2 (100)  NOT NULL , 
     cod_region NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

CREATE TABLE DETALLE_VENTA 
    ( 
     cod_venta NUMBER (4)  NOT NULL , 
     cod_prod  NUMBER (4)  NOT NULL , 
     cantidad  NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE DETALLE_VENTA 
    ADD CONSTRAINT DETALLE_VENTA_PK PRIMARY KEY ( cod_prod, cod_venta ) ;

CREATE TABLE EMPLEADO 
    ( 
     id_empleado   NUMBER (4)  NOT NULL , 
     rut_empleado  VARCHAR2 (10)  NOT NULL , 
     nom_empleado  VARCHAR2 (25)  NOT NULL , 
     ap_paterno    VARCHAR2 (25)  NOT NULL , 
     ap_materno    VARCHAR2 (25)  NOT NULL , 
     fecha_contrat DATE  NOT NULL , 
     sueldo_base   NUMBER (10)  NOT NULL , 
     bono_jefatura NUMBER (10) , 
     activo        CHAR (1)  NOT NULL , 
     tipo_empleado VARCHAR2 (25)  NOT NULL , 
     cod_empleado  NUMBER (4) , 
     cod_salud     NUMBER (4)  NOT NULL , 
     cod_afp       NUMBER (5)  NOT NULL 
    ) 
;

ALTER TABLE EMPLEADO 
    ADD CONSTRAINT EMPLEADO_PK PRIMARY KEY ( id_empleado ) ;

CREATE TABLE MARCA 
    ( 
     id_marca  NUMBER (3)  NOT NULL , 
     nom_marca VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE MARCA 
    ADD CONSTRAINT MARCA_PK PRIMARY KEY ( id_marca ) ;

CREATE TABLE MEDIO_PAGO 
    ( 
     id_mpago  NUMBER (3)  NOT NULL , 
     nom_mpago VARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE MEDIO_PAGO 
    ADD CONSTRAINT MEDIO_PAGO_PK PRIMARY KEY ( id_mpago ) ;

CREATE TABLE PRODUCTO 
    ( 
     id_prod       NUMBER (4)  NOT NULL , 
     nom_prod      VARCHAR2 (100)  NOT NULL , 
     precio_un     NUMBER  NOT NULL , 
     origen_n      CHAR (1)  NOT NULL , 
     stock_min     NUMBER (3)  NOT NULL , 
     activo        CHAR (1) , 
     cod_marca     NUMBER (3)  NOT NULL , 
     cod_cat       NUMBER (3)  NOT NULL , 
     cod_proovedor NUMBER (5)  NOT NULL 
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_PK PRIMARY KEY ( id_prod ) ;

CREATE TABLE PROVEEDOR 
    ( 
     id_proovedor  NUMBER (5)  NOT NULL , 
     nom_proveedor VARCHAR2 (150)  NOT NULL , 
     rut_proveedor VARCHAR2 (10)  NOT NULL , 
     telefono      VARCHAR2 (10)  NOT NULL , 
     email         VARCHAR2 (200)  NOT NULL , 
     direccion     VARCHAR2 (200)  NOT NULL , 
     cod_comuna    NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE PROVEEDOR 
    ADD CONSTRAINT PROVEEDOR_PK PRIMARY KEY ( id_proovedor ) ;

CREATE TABLE REGION 
    ( 
     id_region  NUMBER (4)  NOT NULL , 
     nom_region VARCHAR2 (255)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE SALUD 
    ( 
     id_salud  NUMBER (4)  NOT NULL , 
     nom_salud VARCHAR2 (255)  NOT NULL 
    ) 
;

ALTER TABLE SALUD 
    ADD CONSTRAINT SALUD_PK PRIMARY KEY ( id_salud ) ;

CREATE TABLE VENDEDOR 
    ( 
     id_empleado    NUMBER (4)  NOT NULL , 
     comision_venta NUMBER (5,2)  NOT NULL 
    ) 
;

ALTER TABLE VENDEDOR 
    ADD CONSTRAINT VENDEDOR_PK PRIMARY KEY ( id_empleado ) ;

CREATE TABLE VENTA 
    ( 
     id_venta     NUMBER (4) GENERATED ALWAYS AS IDENTITY
     START WITH 5050
     MINVALUE 5050
     NOMAXVALUE
     INCREMENT BY 3
     NOT NULL, 
     fecha_venta  DATE  NOT NULL , 
     total_venta  NUMBER (10)  NOT NULL , 
     cod_mpago    NUMBER (3)  NOT NULL , 
     cod_empleado NUMBER (4)  NOT NULL 
    ) 
;

ALTER TABLE VENTA 
    ADD CONSTRAINT VENTA_PK PRIMARY KEY ( id_venta ) ;

ALTER TABLE ADMINISTRATIVO 
    ADD CONSTRAINT ADMINISTRATIVO_EMPLEADO_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     cod_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE DETALLE_VENTA 
    ADD CONSTRAINT DET_VENTA_PRODUCTO_FK FOREIGN KEY 
    ( 
     cod_prod
    ) 
    REFERENCES PRODUCTO 
    ( 
     id_prod
    ) 
;

ALTER TABLE DETALLE_VENTA 
    ADD CONSTRAINT DET_VENTA_VENTA_FK FOREIGN KEY 
    ( 
     cod_venta
    ) 
    REFERENCES VENTA 
    ( 
     id_venta
    ) 
;

ALTER TABLE EMPLEADO 
    ADD CONSTRAINT EMPLEADO_AFP_FK FOREIGN KEY 
    ( 
     cod_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE EMPLEADO 
    ADD CONSTRAINT EMPLEADO_EMPLEADO_FK FOREIGN KEY 
    ( 
     cod_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE EMPLEADO 
    ADD CONSTRAINT EMPLEADO_SALUD_FK FOREIGN KEY 
    ( 
     cod_salud
    ) 
    REFERENCES SALUD 
    ( 
     id_salud
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_CATEGORIA_FK FOREIGN KEY 
    ( 
     cod_cat
    ) 
    REFERENCES CATEGORIA 
    ( 
     id_cat
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_MARCA_FK FOREIGN KEY 
    ( 
     cod_marca
    ) 
    REFERENCES MARCA 
    ( 
     id_marca
    ) 
;

ALTER TABLE PRODUCTO 
    ADD CONSTRAINT PRODUCTO_PROVEEDOR_FK FOREIGN KEY 
    ( 
     cod_proovedor
    ) 
    REFERENCES PROVEEDOR 
    ( 
     id_proovedor
    ) 
;

ALTER TABLE PROVEEDOR 
    ADD CONSTRAINT PROVEEDOR_COMUNA_FK FOREIGN KEY 
    ( 
     cod_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;

ALTER TABLE VENDEDOR 
    ADD CONSTRAINT VENDEDOR_EMPLEADO_FK FOREIGN KEY 
    ( 
     id_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE VENTA 
    ADD CONSTRAINT VENTA_EMPLEADO_FK FOREIGN KEY 
    ( 
     cod_empleado
    ) 
    REFERENCES EMPLEADO 
    ( 
     id_empleado
    ) 
;

ALTER TABLE VENTA 
    ADD CONSTRAINT VENTA_MEDIO_PAGO_FK FOREIGN KEY 
    ( 
     cod_mpago
    ) 
    REFERENCES MEDIO_PAGO 
    ( 
     id_mpago
    ) 
;

--CASO 1:
--Tabla AFP, id inicia en 210 y se incrementa en 6, utilizando identity 
--Tabla VENTA, id inicia en 5050 y se incrementa en 3 con identity

--CASO 2: Modificación del modelo

ALTER TABLE EMPLEADO
    ADD CONSTRAINT ck_sueldo_minimo CHECK(sueldo_base >= 400000);

ALTER TABLE VENDEDOR
    ADD CONSTRAINT ck_max_comision CHECK(comision_venta >= 0 AND comision_venta < 0.25);
    
ALTER TABLE PRODUCTO
    ADD CONSTRAINT ck_stock_min CHECK(stock_min > 3);
    
ALTER TABLE PROVEEDOR
    ADD CONSTRAINT un_email_proveedor UNIQUE(email);
    
ALTER TABLE MARCA
    ADD CONSTRAINT un_nom_marca UNIQUE(nom_marca);
    
ALTER TABLE DETALLE_VENTA
    ADD CONSTRAINT  ck_cantidad_mayor_cero CHECK(cantidad > 0);
    
ALTER TABLE EMPLEADO
    ADD CONSTRAINT ck_tipo_empleado CHECK (tipo_empleado IN('Administrativo', 'Vendedor'));

