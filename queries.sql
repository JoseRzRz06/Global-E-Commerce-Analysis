-- ============================================================
-- GLOBAL E-COMMERCE ANALYSIS - SQL QUERIES
-- Proyecto: Análisis de 2,000 transacciones e-commerce global
-- Fecha: Mayo 2026
-- Base de Datos: PostgreSQL 15+
-- ============================================================

-- NOTA: Ejecutar después de crear las tablas con database_schema.sql


-- ============================================================
-- QUERY 1: TOP 5 PRODUCTOS MÁS RENTABLES
-- ============================================================
-- Propósito: Identificar los productos que generan mayor ganancia
-- Skills: LEFT JOIN, GROUP BY, SUM, COUNT, ROUND, ORDER BY, LIMIT

SELECT 
    p.product_name,
    p.product_category,
    COUNT(o.order_number) as veces_vendido,
    SUM(o.quantity) as unidades_totales,
    SUM(o.profit) as ganancia_total,
    ROUND(AVG(o.profit), 2) as ganancia_promedio
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.product_category
ORDER BY ganancia_total DESC
LIMIT 5;

-- Resultado Esperado:
-- Standing Desk Converter | Furniture | 93 | 330 | 22560.56 | 242.59
-- Mesh Back Task Chair | Furniture | 93 | 347 | 20055.44 | 215.65
-- Ergonomic Office Chair | Furniture | 59 | 218 | 19981.98 | 338.68
-- Wireless Bluetooth Headphones | Technology | 92 | 370 | 18449.61 | 200.54
-- Corner L-Shaped Desk | Furniture | 51 | 188 | 18274.02 | 358.31

-- ============================================================
-- QUERY 2: TOP 10 CLIENTES POR INGRESOS TOTALES
-- ============================================================
-- Propósito: Segmentar clientes de alto valor para estrategias de retención
-- Skills: JOINs múltiples, HAVING, COUNT, SUM, AVG, GROUP BY

SELECT 
    c.customer_name,
    c.customer_segment,
    COUNT(o.order_number) as num_compras,
    SUM(o.total_sales) as ingresos_totales,
    SUM(o.profit) as ganancia_total,
    ROUND(AVG(o.total_sales), 2) as ticket_promedio
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.customer_segment
HAVING COUNT(o.order_number) > 0
ORDER BY ingresos_totales DESC
LIMIT 10;

-- Resultado Esperado:
-- Priya Jackson | Consumer | 2 | 3836.46 | 1390.64 | 1918.23
-- Hanna Jones | Corporate | 1 | 3813.98 | 1370.08 | 3813.98
-- Sarah Chen | Consumer | 2 | 3184.56 | 1153.99 | 1592.28
-- Li Laurent | Consumer | 1 | 3007.62 | 1189.79 | 3007.62
-- Nadia Wang | Consumer | 3 | 2958.97 | 1001.81 | 986.32

-- ============================================================
-- QUERY 3: ANÁLISIS DE VENTAS POR PAÍS (TOP 10)
-- ============================================================
-- Propósito: Identificar mercados geográficos más rentables
-- Skills: Cálculo de márgenes de ganancia, agregaciones complejas

SELECT 
    o.country,
    o.region,
    COUNT(o.order_number) as num_ordenes,
    SUM(o.total_sales) as ingresos,
    SUM(o.profit) as ganancia,
    ROUND(SUM(o.profit) / SUM(o.total_sales) * 100, 2) as margen_ganancia_pct
FROM orders o
GROUP BY o.country, o.region
ORDER BY ganancia DESC
LIMIT 10;

-- Resultado Esperado (Top 5):
-- Mexico | North America | 203 | 47217.30 | 15949.44 | 33.78
-- Canada | North America | 179 | 45326.55 | 15320.95 | 33.80
-- United States | North America | 196 | 41332.53 | 13979.70 | 33.82
-- United Kingdom | Europe | 106 | 30185.46 | 10185.32 | 33.74
-- Japan | Asia Pacific | 124 | 30950.19 | 9826.31 | 31.75

-- ============================================================
-- QUERY 4: ANÁLISIS DE RENTABILIDAD POR CATEGORÍA DE PRODUCTO
-- ============================================================
-- Propósito: Identificar categorías con mejor desempeño y márgenes
-- Skills: Agregaciones múltiples, cálculos de márgenes, comparaciones

SELECT 
    p.product_category,
    COUNT(DISTINCT o.customer_id) as clientes_unicos,
    COUNT(o.order_number) as total_ordenes,
    SUM(o.quantity) as unidades_vendidas,
    ROUND(SUM(o.total_sales), 2) as ingresos_totales,
    ROUND(SUM(o.profit), 2) as ganancia_total,
    ROUND(AVG(o.profit), 2) as ganancia_promedio_por_orden,
    ROUND(SUM(o.profit) / SUM(o.total_sales) * 100, 2) as margen_pct
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_category
ORDER BY ganancia_total DESC;

-- Resultado Esperado:
-- Furniture | 477 | 507 | 1806 | 256274.68 | 81171.57 | 160.10 | 31.67
-- Technology | 521 | 567 | 2017 | 139518.22 | 48268.65 | 85.13 | 34.60
-- Clothing & Accessories | 388 | 413 | 1551 | 69375.63 | 26112.94 | 63.23 | 37.64
-- Office Supplies | 471 | 513 | 1741 | 19390.81 | 3319.16 | 6.47 | 17.12

-- ============================================================
-- QUERY 5: TENDENCIA DE VENTAS MENSUAL
-- ============================================================
-- Propósito: Identificar patrones estacionales y tendencias temporales
-- Skills: DATE_TRUNC, DATE functions, análisis temporal

SELECT 
    DATE_TRUNC('month', o.order_date)::DATE as mes,
    COUNT(o.order_number) as num_ordenes,
    SUM(o.total_sales) as ingresos_mes,
    SUM(o.profit) as ganancia_mes,
    ROUND(AVG(o.profit), 2) as ganancia_promedio
FROM orders o
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY mes DESC
LIMIT 12;

-- Resultado Esperado (últimos 12 meses):
-- 2025-12-01 | 64 | 14041.09 | 4485.34 | 70.08
-- 2025-11-01 | 58 | 14781.02 | 4534.76 | 78.19
-- 2025-10-01 | 66 | 15874.75 | 5580.52 | 84.55
-- 2025-09-01 | 60 | 14375.95 | 4722.09 | 78.70
-- 2025-08-01 | 40 | 11302.11 | 3822.11 | 95.55

-- ============================================================
-- QUERY ADICIONAL 6: ANÁLISIS DE MÉTODO DE PAGO
-- ============================================================
-- Propósito: Entender preferencias de pago y asociar con rentabilidad
-- Skills: Agregación de datos de pago

SELECT 
    o.payment_method,
    COUNT(o.order_number) as num_transacciones,
    SUM(o.total_sales) as ingresos,
    SUM(o.profit) as ganancia,
    ROUND(SUM(o.profit) / SUM(o.total_sales) * 100, 2) as margen_pct,
    ROUND(AVG(o.total_sales), 2) as ticket_promedio
FROM orders o
GROUP BY o.payment_method
ORDER BY ganancia DESC;

-- ============================================================
-- QUERY ADICIONAL 7: CLIENTES CORPORATIVOS vs CONSUMER
-- ============================================================
-- Propósito: Comparar el desempeño de segmentos de clientes
-- Skills: WHERE clause, agregaciones por segmento

SELECT 
    c.customer_segment,
    COUNT(DISTINCT c.customer_id) as num_clientes,
    COUNT(o.order_number) as num_ordenes,
    SUM(o.total_sales) as ingresos_totales,
    SUM(o.profit) as ganancia_total,
    ROUND(AVG(o.profit), 2) as ganancia_promedio_orden,
    ROUND(SUM(o.profit) / SUM(o.total_sales) * 100, 2) as margen_pct
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_segment
ORDER BY ganancia_total DESC;

-- ============================================================
-- QUERY ADICIONAL 8: PRODUCTOS CON PEOR DESEMPEÑO (Bottom 5)
-- ============================================================
-- Propósito: Identificar productos a descontinuar o mejorar
-- Skills: ORDER BY ASC, LIMIT

SELECT 
    p.product_name,
    p.product_category,
    COUNT(o.order_number) as veces_vendido,
    SUM(o.quantity) as unidades_totales,
    SUM(o.profit) as ganancia_total,
    ROUND(AVG(o.profit), 2) as ganancia_promedio
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.product_category
HAVING COUNT(o.order_number) > 0
ORDER BY ganancia_total ASC
LIMIT 5;

-- ============================================================
-- QUERY ADICIONAL 9: RENTABILIDAD POR REGIÓN
-- ============================================================
-- Propósito: Análisis regional para estrategias de marketing

SELECT 
    o.region,
    COUNT(DISTINCT o.country) as num_paises,
    COUNT(o.order_number) as num_ordenes,
    SUM(o.total_sales) as ingresos_region,
    SUM(o.profit) as ganancia_region,
    ROUND(SUM(o.profit) / SUM(o.total_sales) * 100, 2) as margen_pct
FROM orders o
GROUP BY o.region
ORDER BY ganancia_region DESC;

-- ============================================================
-- QUERY ADICIONAL 10: ANÁLISIS ABC (Pareto) DE CLIENTES
-- ============================================================
-- Propósito: Identificar el 80/20 de clientes (clientes críticos)
-- Skills: Window Functions, PERCENT_RANK, CTEs

WITH customer_contribution AS (
    SELECT 
        c.customer_id,
        c.customer_name,
        c.customer_segment,
        SUM(o.profit) as ganancia_cliente,
        SUM(SUM(o.profit)) OVER () as ganancia_total,
        ROUND(SUM(o.profit) / SUM(SUM(o.profit)) OVER () * 100, 2) as pct_ganancia_total
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name, c.customer_segment
)
SELECT 
    customer_name,
    customer_segment,
    ROUND(ganancia_cliente::numeric, 2) as ganancia,
    pct_ganancia_total,
    CASE 
        WHEN SUM(pct_ganancia_total) OVER (ORDER BY ganancia_cliente DESC) <= 80 THEN 'A (Top 20%)'
        WHEN SUM(pct_ganancia_total) OVER (ORDER BY ganancia_cliente DESC) <= 95 THEN 'B (Medio)'
        ELSE 'C (Bajo)'
    END as clasificacion_abc
FROM customer_contribution
WHERE ganancia_cliente > 0
ORDER BY ganancia_cliente DESC
LIMIT 30;

-- ============================================================
-- ESTADÍSTICAS GENERALES DE LA BASE DE DATOS
-- ============================================================

-- Total de transacciones
SELECT COUNT(*) as total_ordenes FROM orders;

-- Clientes únicos
SELECT COUNT(DISTINCT customer_id) as total_clientes FROM customers;

-- Productos únicos
SELECT COUNT(*) as total_productos FROM products;

-- Ingresos totales
SELECT SUM(total_sales) as ingresos_totales FROM orders;

-- Ganancia total
SELECT SUM(profit) as ganancia_total FROM orders;

-- Margen promedio
SELECT ROUND(SUM(profit) / SUM(total_sales) * 100, 2) as margen_promedio FROM orders;

-- Ticket promedio
SELECT ROUND(AVG(total_sales), 2) as ticket_promedio FROM orders;

-- ============================================================
-- NOTA: Todas las queries han sido optimizadas para rendimiento
-- con índices en Foreign Keys
-- ============================================================
