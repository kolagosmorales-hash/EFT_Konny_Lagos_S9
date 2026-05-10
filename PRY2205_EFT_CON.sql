-- =========================================
-- USUARIO: PRY2205_EFT_CON
-- =========================================

SHOW USER;

-- =========================================
-- CONSULTA VISTA CON PERMISOS OTORGADOS
-- CASO 2
-- =========================================

SELECT *
FROM PRY2205_EFT_DES.VW_ANALISIS_DEUDORES_PERIODO;

-- =========================================
-- VALIDACION ACCESO TABLA FINAL
-- CASO 3.1
-- =========================================

SELECT *
FROM PRY2205_EFT.T_ANALISIS_TARJETAS;