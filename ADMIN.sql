-- =========================================
-- CASO 1: ESTRATEGIA DE SEGURIDAD
-- USUARIO: ADMIN
-- =========================================

SHOW USER;

-- =========================================
-- CREACIÓN DE USUARIOS
-- =========================================

CREATE USER PRY2205_EFT
IDENTIFIED BY Pry2205_SeM88
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP 
QUOTA 10M ON USERS;

CREATE USER PRY2205_EFT_DES
IDENTIFIED BY Pry2205_SeM88
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA 10M ON USERS;

CREATE USER PRY2205_EFT_CON
IDENTIFIED BY Pry2205_SeM88
DEFAULT TABLESPACE USERS
TEMPORARY TABLESPACE TEMP
QUOTA 10M ON USERS;

-- =========================================
-- PERMISOS DE CONEXIÓN
-- =========================================

GRANT CREATE SESSION TO PRY2205_EFT;
GRANT CREATE SESSION TO PRY2205_EFT_DES;
GRANT CREATE SESSION TO PRY2205_EFT_CON;

-- =========================================
-- CREACIÓN DE ROLES
-- =========================================

CREATE ROLE PRY2205_ROL_D;
CREATE ROLE PRY2205_ROL_C;

-- =========================================
-- PRIVILEGIOS PARA PRY2205_EFT
-- =========================================

GRANT CREATE TABLE TO PRY2205_EFT;
GRANT CREATE VIEW TO PRY2205_EFT;
GRANT CREATE SEQUENCE TO PRY2205_EFT;
GRANT CREATE SYNONYM TO PRY2205_EFT;
GRANT CREATE PUBLIC SYNONYM TO PRY2205_EFT;
GRANT CREATE ANY INDEX TO  PRY2205_EFT;

-- =========================================
-- PRIVILEGIOS PARA PRY2205_EFT_DES
-- =========================================

GRANT CREATE VIEW TO PRY2205_EFT_DES;
GRANT CREATE PROCEDURE TO PRY2205_EFT_DES;
GRANT CREATE SEQUENCE TO PRY2205_EFT_DES;

-- =========================================
-- ASIGNACIÓN DE ROLES
-- =========================================

GRANT PRY2205_ROL_D TO PRY2205_EFT_DES;
GRANT PRY2205_ROL_C TO PRY2205_EFT_CON;

