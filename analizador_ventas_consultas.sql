-- ============================================================
-- ANALIZADOR DE VENTAS DE UN COMERCIO
-- Motor: PostgreSQL
-- Descripcion: consultas de analisis comercial sobre productos,
-- proveedores, ventas y detalle_venta.
-- ============================================================


-- 1. RESUMEN GENERAL DE VENTAS
SELECT
    COUNT(DISTINCT v.id_venta) AS total_ventas,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.precio_unitario * d.cantidad) AS facturacion_total,
    ROUND(
        SUM(d.precio_unitario * d.cantidad)
        / NULLIF(COUNT(DISTINCT v.id_venta), 0),
        2
    ) AS ticket_promedio
FROM ventas v
INNER JOIN detalle_venta d
    ON v.id_venta = d.id_venta;


-- 2. RENTABILIDAD GENERAL
-- Nota: utiliza el precio_compra actual de Productos como costo unitario.
-- Para analisis historico exacto, conviene guardar el costo al momento
-- de cada venta dentro del detalle de venta.
SELECT
    SUM(d.precio_unitario * d.cantidad) AS ingresos_totales,
    SUM(p.precio_compra * d.cantidad) AS costo_total,
    SUM(
        (d.precio_unitario - p.precio_compra) * d.cantidad
    ) AS ganancia_bruta,
    ROUND(
        SUM(
            (d.precio_unitario - p.precio_compra) * d.cantidad
        ) * 100.0
        / NULLIF(SUM(d.precio_unitario * d.cantidad), 0),
        2
    ) AS margen_ganancia_porcentaje
FROM detalle_venta d
INNER JOIN productos p
    ON d.id_producto = p.id_producto;


-- 3. PRODUCTOS MAS VENDIDOS
SELECT
    p.id_producto,
    p.nombre,
    p.categoria,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.precio_unitario * d.cantidad) AS ingresos_totales,
    SUM(
        (d.precio_unitario - p.precio_compra) * d.cantidad
    ) AS ganancia_bruta
FROM productos p
INNER JOIN detalle_venta d
    ON p.id_producto = d.id_producto
GROUP BY
    p.id_producto,
    p.nombre,
    p.categoria
ORDER BY unidades_vendidas DESC;


-- 4. RENDIMIENTO POR CATEGORIA
SELECT
    p.categoria,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.precio_unitario * d.cantidad) AS ingresos_totales,
    SUM(p.precio_compra * d.cantidad) AS costo_total,
    SUM(
        (d.precio_unitario - p.precio_compra) * d.cantidad
    ) AS ganancia_bruta,
    ROUND(
        SUM(
            (d.precio_unitario - p.precio_compra) * d.cantidad
        ) * 100.0
        / NULLIF(SUM(d.precio_unitario * d.cantidad), 0),
        2
    ) AS margen_porcentual
FROM productos p
INNER JOIN detalle_venta d
    ON p.id_producto = d.id_producto
GROUP BY p.categoria
ORDER BY ingresos_totales DESC;


-- 5. ANALISIS POR METODO DE PAGO
SELECT
    v.metodo_pago,
    COUNT(DISTINCT v.id_venta) AS cantidad_ventas,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.precio_unitario * d.cantidad) AS ingresos_totales,
    ROUND(
        SUM(d.precio_unitario * d.cantidad)
        / NULLIF(COUNT(DISTINCT v.id_venta), 0),
        2
    ) AS ticket_promedio
FROM ventas v
INNER JOIN detalle_venta d
    ON v.id_venta = d.id_venta
GROUP BY v.metodo_pago
ORDER BY ingresos_totales DESC;


-- 6. RENDIMIENTO POR PROVEEDOR
-- Mide los resultados de venta de los productos asociados a cada proveedor.
SELECT
    pr.id_proveedor,
    pr.nombre AS proveedor,
    COUNT(DISTINCT p.id_producto) AS productos_suministrados,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.precio_unitario * d.cantidad) AS ingresos_generados,
    SUM(p.precio_compra * d.cantidad) AS costo_total,
    SUM(
        (d.precio_unitario - p.precio_compra) * d.cantidad
    ) AS ganancia_bruta
FROM proveedores pr
INNER JOIN productos p
    ON pr.id_proveedor = p.id_proveedor
INNER JOIN detalle_venta d
    ON p.id_producto = d.id_producto
GROUP BY
    pr.id_proveedor,
    pr.nombre
ORDER BY ganancia_bruta DESC;
