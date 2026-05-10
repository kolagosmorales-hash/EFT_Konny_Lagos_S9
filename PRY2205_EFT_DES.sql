
-- =========================================
-- CASO 2: CREACIÓN DE INFORME
-- USUARIO: PRY2205_EFT_DES
-- =========================================

SHOW USER;

-- =========================================
-- CREACIÓN DE VISTA
-- =========================================

CREATE OR REPLACE VIEW VW_ANALISIS_DEUDORES_PERIODO AS
SELECT
    -- RUT completo
    d.NUMRUN || '-' || d.DVRUN AS Rut_deudor,

    -- Nombre completo 
    INITCAP(
        d.PNOMBRE || ' ' ||
        d.APPATERNO || ' ' ||
        NVL(d.APMATERNO, '')
    ) AS Nombre_deudor,

    -- Total de cuotas pactadas
    COUNT(c.NRO_CUOTA) AS Total_cuotas,

    -- Promedio del valor de cuotas
    ROUND(AVG(c.VALOR_CUOTA), 0) AS Promedio_valor_cuotas,

    -- Fecha de la cuota más antigua del año anterior
    TO_CHAR(
        MIN(
            CASE
                WHEN EXTRACT(YEAR FROM c.FECHA_VENC_CUOTA) =
                     EXTRACT(YEAR FROM SYSDATE) - 1
                THEN c.FECHA_VENC_CUOTA
            END
        ),
        'DD/MM/YYYY'
    ) AS Fecha_mas_antigua,

    -- Teléfono o mensaje si no existe
    NVL(
        TO_CHAR(d.FONO_CONTACTO),
        'Sin Información'
    ) AS Telefono,

    -- Ocupación en mayúsculas
    UPPER(o.NOMBRE_PROF_OFIC) AS Ocupacion,

    -- Cupo disponible de compra
    t.CUPO_DISP_COMPRA AS Cupo_disp_compra

FROM DEUDOR d
JOIN TARJETA_DEUDOR t
    ON d.NUMRUN = t.NUMRUN
JOIN CUOTA_TARJETAS c
    ON t.NRO_TARJETA = c.NRO_TARJETA
JOIN OCUPACION o
    ON d.COD_OCUPACION = o.COD_OCUPACION

-- Excluir ocupación Ingeniero
WHERE UPPER(o.NOMBRE_PROF_OFIC) <> 'INGENIERO'

GROUP BY
    d.NUMRUN,
    d.DVRUN,
    d.PNOMBRE,
    d.APPATERNO,
    d.APMATERNO,
    d.FONO_CONTACTO,
    o.NOMBRE_PROF_OFIC,
    t.CUPO_DISP_COMPRA

-- Filtrar promedios menores al máximo promedio general
HAVING AVG(c.VALOR_CUOTA) <
(
    SELECT MAX(promedio)
    FROM (
        SELECT AVG(VALOR_CUOTA) AS promedio
        FROM CUOTA_TARJETAS
        GROUP BY NRO_TARJETA
    )
)

-- Orden solicitado
ORDER BY
    Total_cuotas ASC,
    Cupo_disp_compra ASC;

-- =========================================
-- VALIDACIÓN DE LA VISTA
-- =========================================

SELECT *
FROM VW_ANALISIS_DEUDORES_PERIODO;

-- =========================================
-- PERMISO PARA USUARIO CONSULTA
-- =========================================

GRANT SELECT ON VW_ANALISIS_DEUDORES_PERIODO
TO PRY2205_EFT_CON;