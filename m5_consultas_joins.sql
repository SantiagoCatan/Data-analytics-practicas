/*
    RetailPro - Modulo 5
    Archivo: m5_consultas_joins.sql
    Motor: Microsoft SQL Server
    Consultas de integracion y analisis mediante JOIN y UNION ALL.
*/

USE Ventas_Tech_DB;
GO

-- =====================================================
-- CONSULTA 1: VISTA BASE DEL PROYECTO (INNER JOIN)
-- Proposito: reunir en una sola vista los datos de cada
-- venta junto con la informacion descriptiva del cliente,
-- producto y categoria. Sirve como fuente para Power BI.
-- =====================================================
SELECT
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.ciudad,
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    (v.cantidad * v.precio_unitario) AS total_venta
FROM dbo.ventas AS v
INNER JOIN dbo.clientes AS c
    ON v.id_cliente = c.id_cliente
INNER JOIN dbo.productos AS p
    ON v.id_producto = p.id_producto
INNER JOIN dbo.categorias AS cat
    ON p.id_categoria = cat.id_categoria
ORDER BY
    v.fecha_venta,
    v.id_venta;
GO

-- Hallazgo: la vista reúne las 10 ventas registradas y agrega
-- nombre, ciudad y categoría para facilitar filtros y análisis.
GO

-- =====================================================
-- DATOS ADICIONALES PARA PROBAR REGISTROS SIN VENTAS
-- Se agregan dos clientes y un producto que no tienen
-- operaciones asociadas. Se evita duplicarlos al reejecutar.
-- =====================================================
IF NOT EXISTS (SELECT 1 FROM dbo.clientes WHERE id_cliente = 6)
BEGIN
    INSERT INTO dbo.clientes
        (id_cliente, nombre, email, ciudad, fecha_registro)
    VALUES
        (6, 'Julián Ortiz', 'julian@mail.com', 'Salta', '2024-03-20');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.clientes WHERE id_cliente = 7)
BEGIN
    INSERT INTO dbo.clientes
        (id_cliente, nombre, email, ciudad, fecha_registro)
    VALUES
        (7, 'Sofía Paz', 'sofia@mail.com', 'Neuquén', '2024-03-22');
END;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.productos WHERE id_producto = 7)
BEGIN
    INSERT INTO dbo.productos
        (id_producto, nombre_producto, id_categoria, precio, stock, activo)
    VALUES
        (7, 'Webcam HD', 2, 65.00, 25, 1);
END;
GO

-- =====================================================
-- CONSULTA 2: CLIENTES SIN VENTAS (LEFT JOIN)
-- Proposito: detectar clientes registrados que todavía
-- no realizaron compras, para que el área de CRM pueda
-- contactarlos y desarrollar acciones de seguimiento.
-- =====================================================
SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM dbo.clientes AS c
LEFT JOIN dbo.ventas AS v
    ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL
ORDER BY c.id_cliente;
GO

-- Hallazgo: aparecen 2 clientes sin compras: Julián Ortiz
-- y Sofía Paz. CRM puede contactarlos para impulsar su primera compra.
GO

-- =====================================================
-- CONSULTA 3: PRODUCTOS SIN VENTAS (LEFT JOIN)
-- Proposito: identificar artículos del catálogo que no
-- registran operaciones, para que el área comercial revise
-- su promoción, visibilidad o conveniencia de mantener stock.
-- =====================================================
SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM dbo.productos AS p
INNER JOIN dbo.categorias AS cat
    ON p.id_categoria = cat.id_categoria
LEFT JOIN dbo.ventas AS v
    ON p.id_producto = v.id_producto
WHERE v.id_producto IS NULL
ORDER BY p.id_producto;
GO

-- Hallazgo: aparece 1 producto sin ventas: Webcam HD, de la
-- categoría Accesorios. El área comercial puede revisar su promoción.
GO

-- =====================================================
-- CONSULTA 4: CONSOLIDADO POR PERIODO (UNION ALL)
-- Proposito: comparar la facturacion entre dos tramos de
-- marzo. La etiqueta de periodo se crea como texto fijo en
-- cada SELECT porque la tabla ventas no tiene canal.
-- =====================================================
SELECT
    periodo,
    SUM(total_venta) AS total_periodo
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total_venta,
        'Primera parte de marzo' AS periodo
    FROM dbo.ventas
    WHERE fecha_venta <= '2024-03-10'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total_venta,
        'Segunda parte de marzo' AS periodo
    FROM dbo.ventas
    WHERE fecha_venta > '2024-03-10'
) AS consolidado
GROUP BY periodo
ORDER BY periodo;
GO

-- Hallazgo: la primera parte de marzo facturó $3.620 y la
-- segunda $2.824; el primer tramo generó $796 más.
GO
