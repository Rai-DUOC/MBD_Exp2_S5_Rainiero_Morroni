-- Generado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   en:        2025-09-15 02:32:54 CLST
--   sitio:      Oracle Database 11g
--   tipo:      Oracle Database 11g



-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE AFP 
    ( 
     id_afp     NUMBER (6)  NOT NULL , 
     nombre_afp VARCHAR2 (100 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE AFP 
    ADD CONSTRAINT AFP_PK PRIMARY KEY ( id_afp ) ;

CREATE TABLE ATENCION_MEDICA 
    ( 
     id_atencion          NUMBER (8)  NOT NULL , 
     fecha_hora           TIMESTAMP  NOT NULL , 
--  'General', 'Urgencia' o 'Preventiva'.
     tipo_atencion        VARCHAR2 (25 CHAR)  NOT NULL , 
     diagnostico          VARCHAR2 (255 CHAR) , 
     PACIENTE_id_paciente NUMBER (8)  NOT NULL , 
     MEDICO_id_medico     NUMBER (8)  NOT NULL 
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_PK PRIMARY KEY ( id_atencion ) ;

CREATE TABLE COMUNA 
    ( 
     id_comuna        NUMBER (6)  NOT NULL , 
     nombre_comuna    VARCHAR2 (50 CHAR)  NOT NULL , 
     REGION_id_region NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna ) ;

CREATE TABLE ESPECIALIDAD 
    ( 
     id_especialidad     NUMBER (8)  NOT NULL , 
--  'Medicina General, 'Ginecologia', 'Psicologia'.
     nombre_especialidad VARCHAR2 (50)  NOT NULL 
    ) 
;

ALTER TABLE ESPECIALIDAD 
    ADD CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY ( id_especialidad ) ;

CREATE TABLE EXAMEN_LAB 
    ( 
     id_examen                   NUMBER (8)  NOT NULL , 
     nombre_examen               VARCHAR2 (25 CHAR)  NOT NULL , 
     tipo_muestra                VARCHAR2 (25 CHAR)  NOT NULL , 
     indicaciones_preparacion    VARCHAR2 (255) , 
     ATENCION_MEDICA_id_atencion NUMBER (8)  NOT NULL 
    ) 
;

ALTER TABLE EXAMEN_LAB 
    ADD CONSTRAINT EXAMEN_LAB_PK PRIMARY KEY ( id_examen ) ;

CREATE TABLE INSTN_SALUD 
    ( 
     id_inst     NUMBER (6)  NOT NULL , 
     nombre_inst VARCHAR2 (100 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE INSTN_SALUD 
    ADD CONSTRAINT INSTN_SALUD_PK PRIMARY KEY ( id_inst ) ;

CREATE TABLE MEDICO 
    ( 
     rut                          VARCHAR2 (12 CHAR)  NOT NULL , 
     id_medico                    NUMBER (8)  NOT NULL , 
     fecha_ingreso                DATE  NOT NULL , 
     ESPECIALIDAD_id_especialidad NUMBER (8)  NOT NULL , 
     AFP_id_afp                   NUMBER (6)  NOT NULL , 
     INSTN_SALUD_id_inst          NUMBER (6)  NOT NULL , 
     MEDICO_id_supervisor         NUMBER (8) 
    ) 
;
CREATE UNIQUE INDEX MEDICO__IDX ON MEDICO 
    ( 
     MEDICO_id_supervisor ASC 
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PK PRIMARY KEY ( rut ) ;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PKv1 UNIQUE ( id_medico ) ;

CREATE TABLE MEDIO_PAGO 
    ( 
     id_medio_pago               NUMBER (8)  NOT NULL , 
--  'Efectivo', 'Tarjeta', 'Convenio'.
     tipo_medio_pago             VARCHAR2 (25)  NOT NULL , 
     fecha_pago                  DATE  NOT NULL , 
     monto_pago                  INTEGER  NOT NULL , 
     ATENCION_MEDICA_id_atencion NUMBER (8)  NOT NULL 
    ) 
;
CREATE UNIQUE INDEX MEDIO_PAGO__IDX ON MEDIO_PAGO 
    ( 
     ATENCION_MEDICA_id_atencion ASC 
    ) 
;

ALTER TABLE MEDIO_PAGO 
    ADD CONSTRAINT MEDIO_PAGO_PK PRIMARY KEY ( id_medio_pago ) ;

CREATE TABLE PACIENTE 
    ( 
     rut          VARCHAR2 (12 CHAR)  NOT NULL , 
     id_paciente  NUMBER (8)  NOT NULL , 
--  'Estudiante', 'Funcionario' o 'Externo'
     tipo_usuario VARCHAR2 (50 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PK PRIMARY KEY ( rut ) ;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PKv1 UNIQUE ( id_paciente ) ;

CREATE TABLE PAGO_CONVENIO 
    ( 
     id_medio_pago   NUMBER (8)  NOT NULL , 
     id_convenio     NUMBER (6)  NOT NULL , 
     nombre_convenio VARCHAR2 (25 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE PAGO_CONVENIO 
    ADD CONSTRAINT PAGO_CONVENIO_PK PRIMARY KEY ( id_medio_pago ) ;

ALTER TABLE PAGO_CONVENIO 
    ADD CONSTRAINT PAGO_CONVENIO_PKv1 UNIQUE ( id_convenio ) ;

CREATE TABLE PAGO_EFECTIVO 
    ( 
     id_medio_pago    NUMBER (8)  NOT NULL , 
     id_pago_efectivo NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE PAGO_EFECTIVO 
    ADD CONSTRAINT PAGO_EFECTIVO_PK PRIMARY KEY ( id_medio_pago ) ;

ALTER TABLE PAGO_EFECTIVO 
    ADD CONSTRAINT PAGO_EFECTIVO_PKv1 UNIQUE ( id_pago_efectivo ) ;

CREATE TABLE PAGO_TARJETA 
    ( 
     id_medio_pago    NUMBER (8)  NOT NULL , 
     id_pago_tarjeta  NUMBER (8)  NOT NULL , 
     tipo_tarjeta     VARCHAR2 (25 CHAR)  NOT NULL , 
     cod_autorizacion NUMBER (10)  NOT NULL , 
     banco_emisor     VARCHAR2 (25 CHAR)  NOT NULL 
    ) 
;

ALTER TABLE PAGO_TARJETA 
    ADD CONSTRAINT PAGO_TARJETA_PK PRIMARY KEY ( id_medio_pago ) ;

ALTER TABLE PAGO_TARJETA 
    ADD CONSTRAINT PAGO_TARJETA_PKv1 UNIQUE ( id_pago_tarjeta ) ;

CREATE TABLE PERSONA 
    ( 
     rut              VARCHAR2 (12 CHAR)  NOT NULL , 
     nombres          VARCHAR2 (50 CHAR)  NOT NULL , 
     apellido_paterno VARCHAR2 (25 CHAR)  NOT NULL , 
     apellido_materno VARCHAR2 (25 CHAR)  NOT NULL , 
     sexo             CHAR (1 CHAR)  NOT NULL , 
     fecha_nacimiento DATE  NOT NULL , 
     direccion        VARCHAR2 (255 CHAR)  NOT NULL , 
     telefono         NUMBER (9)  NOT NULL , 
     COMUNA_id_comuna NUMBER (6)  NOT NULL 
    ) 
;

ALTER TABLE PERSONA 
    ADD CONSTRAINT PERSONA_PK PRIMARY KEY ( rut ) ;

CREATE TABLE REGION 
    ( 
     id_region     NUMBER (6)  NOT NULL , 
     nombre_region VARCHAR2 (100)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_medico
    ) 
    REFERENCES MEDICO 
    ( 
     id_medico
    ) 
;

ALTER TABLE ATENCION_MEDICA 
    ADD CONSTRAINT ATENCION_MEDICA_PACIENTE_FK FOREIGN KEY 
    ( 
     PACIENTE_id_paciente
    ) 
    REFERENCES PACIENTE 
    ( 
     id_paciente
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY 
    ( 
     REGION_id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;

ALTER TABLE EXAMEN_LAB 
    ADD CONSTRAINT EXAMEN_LAB_ATENCION_MEDICA_FK FOREIGN KEY 
    ( 
     ATENCION_MEDICA_id_atencion
    ) 
    REFERENCES ATENCION_MEDICA 
    ( 
     id_atencion
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_AFP_FK FOREIGN KEY 
    ( 
     AFP_id_afp
    ) 
    REFERENCES AFP 
    ( 
     id_afp
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_ESPECIALIDAD_FK FOREIGN KEY 
    ( 
     ESPECIALIDAD_id_especialidad
    ) 
    REFERENCES ESPECIALIDAD 
    ( 
     id_especialidad
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_INSTN_SALUD_FK FOREIGN KEY 
    ( 
     INSTN_SALUD_id_inst
    ) 
    REFERENCES INSTN_SALUD 
    ( 
     id_inst
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_MEDICO_FK FOREIGN KEY 
    ( 
     MEDICO_id_supervisor
    ) 
    REFERENCES MEDICO 
    ( 
     id_medico
    ) 
;

ALTER TABLE MEDICO 
    ADD CONSTRAINT MEDICO_PERSONA_FK FOREIGN KEY 
    ( 
     rut
    ) 
    REFERENCES PERSONA 
    ( 
     rut
    ) 
;

ALTER TABLE MEDIO_PAGO 
    ADD CONSTRAINT MEDIO_PAGO_ATENCION_MEDICA_FK FOREIGN KEY 
    ( 
     ATENCION_MEDICA_id_atencion
    ) 
    REFERENCES ATENCION_MEDICA 
    ( 
     id_atencion
    ) 
;

ALTER TABLE PACIENTE 
    ADD CONSTRAINT PACIENTE_PERSONA_FK FOREIGN KEY 
    ( 
     rut
    ) 
    REFERENCES PERSONA 
    ( 
     rut
    ) 
;

ALTER TABLE PAGO_CONVENIO 
    ADD CONSTRAINT PAGO_CONVENIO_MEDIO_PAGO_FK FOREIGN KEY 
    ( 
     id_medio_pago
    ) 
    REFERENCES MEDIO_PAGO 
    ( 
     id_medio_pago
    ) 
;

ALTER TABLE PAGO_EFECTIVO 
    ADD CONSTRAINT PAGO_EFECTIVO_MEDIO_PAGO_FK FOREIGN KEY 
    ( 
     id_medio_pago
    ) 
    REFERENCES MEDIO_PAGO 
    ( 
     id_medio_pago
    ) 
;

ALTER TABLE PAGO_TARJETA 
    ADD CONSTRAINT PAGO_TARJETA_MEDIO_PAGO_FK FOREIGN KEY 
    ( 
     id_medio_pago
    ) 
    REFERENCES MEDIO_PAGO 
    ( 
     id_medio_pago
    ) 
;

ALTER TABLE PERSONA 
    ADD CONSTRAINT PERSONA_COMUNA_FK FOREIGN KEY 
    ( 
     COMUNA_id_comuna
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna
    ) 
;



-- Informe de Resumen de Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            14
-- CREATE INDEX                             2
-- ALTER TABLE                             34
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           0
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
