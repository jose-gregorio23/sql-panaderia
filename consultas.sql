-- ============================================================
-- Consultas de análisis — Panadería
-- Ejecutar sobre la base de datos "panaderia"
-- ============================================================

USE panaderia;

-- 1. Recaudación por día
SELECT
    fecha,
    COUNT(*)             AS cantidad_ventas,
    SUM(total)           AS recaudado
FROM ventas
GROUP BY fecha
ORDER BY fecha;

-- 2. Productos más vendidos por cantidad
SELECT
    p.id,
    p.nombre,
    p.categoria,
    SUM(d.cantidad)                        AS unidades,
    SUM(d.cantidad * d.precio_unitario)    AS ingresos
FROM detalle_ventas AS d
INNER JOIN productos AS p ON p.id = d.id_producto
GROUP BY p.id, p.nombre, p.categoria
ORDER BY unidades DESC
LIMIT 10;

-- 3. Ingresos por categoría
SELECT
    p.categoria,
    SUM(d.cantidad)                     AS unidades,
    SUM(d.cantidad * d.precio_unitario) AS ingresos
FROM detalle_ventas AS d
INNER JOIN productos AS p ON p.id = d.id_producto
GROUP BY p.categoria
ORDER BY ingresos DESC;

-- 4. Clientes con mayor gasto
SELECT
    c.id,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    c.distrito,
    COUNT(v.id)                       AS compras,
    SUM(v.total)                      AS gasto_total
FROM clientes AS c
INNER JOIN ventas AS v ON v.id_cliente = c.id
GROUP BY c.id, cliente, c.distrito
ORDER BY gasto_total DESC;

-- 5. Uso de métodos de pago
SELECT
    metodo_pago,
    COUNT(*)   AS operaciones,
    SUM(total) AS monto
FROM ventas
GROUP BY metodo_pago
ORDER BY monto DESC;

-- 6. Productos sin ninguna venta
SELECT
    p.id,
    p.nombre,
    p.categoria,
    p.stock
FROM productos AS p
LEFT JOIN detalle_ventas AS d ON d.id_producto = p.id
WHERE d.id_producto IS NULL
ORDER BY p.nombre;

-- 7. Ventas por distrito
SELECT
    c.distrito,
    COUNT(v.id)   AS compras,
    SUM(v.total)  AS recaudado
FROM clientes AS c
INNER JOIN ventas AS v ON v.id_cliente = c.id
GROUP BY c.distrito
ORDER BY recaudado DESC;

-- 8. Control de calidad: el total de la venta no coincide con su detalle
SELECT
    v.id                              AS venta,
    v.total                           AS total_registrado,
    SUM(d.cantidad * d.precio_unitario) AS total_del_detalle,
    ROUND(v.total - SUM(d.cantidad * d.precio_unitario), 2) AS diferencia
FROM ventas AS v
INNER JOIN detalle_ventas AS d ON d.id_venta = v.id
GROUP BY v.id, v.total
HAVING ABS(v.total - SUM(d.cantidad * d.precio_unitario)) > 0.001
ORDER BY v.id;
