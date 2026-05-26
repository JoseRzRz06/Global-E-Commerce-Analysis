-- ============================================================
-- GLOBAL E-COMMERCE DATABASE - SCHEMA CREATION SCRIPT
-- ============================================================
-- Propósito: Crear la estructura normalizada (3NF) de la base de datos
-- Fecha: Mayo 2026
-- Base de Datos: PostgreSQL 15+
-- ============================================================

-- Crear base de datos (ejecutar como superuser)
-- CREATE DATABASE global_ecommerce;

-- Conectar a la base de datos
-- \c global_ecommerce

-- ============================================================
-- 1. TABLA CUSTOMERS (Clientes únicos)
-- ============================================================

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL UNIQUE,
    customer_segment VARCHAR(50) NOT NULL CHECK (customer_segment IN ('Consumer', 'Corporate'))
);

-- Crear índice para búsquedas frecuentes
CREATE INDEX idx_customers_name ON customers(customer_name);
CREATE INDEX idx_customers_segment ON customers(customer_segment);

-- Comentarios de tabla
COMMENT ON TABLE customers IS 'Almacena datos únicos de clientes con su segmento de negocio';
COMMENT ON COLUMN customers.customer_id IS 'Identificador único del cliente';
COMMENT ON COLUMN customers.customer_name IS 'Nombre completo del cliente';
COMMENT ON COLUMN customers.customer_segment IS 'Segmento del cliente: Consumer o Corporate';

-- ============================================================
-- 2. TABLA PRODUCTS (Productos únicos)
-- ============================================================

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL UNIQUE,
    product_category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price > 0)
);

-- Crear índices
CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_products_category ON products(product_category);

-- Comentarios
COMMENT ON TABLE products IS 'Almacena datos únicos de productos con su categoría y precio unitario';
COMMENT ON COLUMN products.product_id IS 'Identificador único del producto';
COMMENT ON COLUMN products.product_name IS 'Nombre descriptivo del producto';
COMMENT ON COLUMN products.product_category IS 'Categoría a la que pertenece el producto';
COMMENT ON COLUMN products.unit_price IS 'Precio unitario del producto en USD';

-- ============================================================
-- 3. TABLA ORDERS (Transacciones - Tabla de Hechos)
-- ============================================================

CREATE TABLE orders (
    order_number SERIAL PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    discount_percent DECIMAL(5, 2) DEFAULT 0 CHECK (discount_percent >= 0 AND discount_percent <= 100),
    total_sales DECIMAL(12, 2) NOT NULL CHECK (total_sales > 0),
    shipping_cost DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (shipping_cost >= 0),
    profit DECIMAL(12, 2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    region VARCHAR(50) NOT NULL
);

-- Crear índices para optimización de queries
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_product_id ON orders(product_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orders_country ON orders(country);
CREATE INDEX idx_orders_region ON orders(region);
CREATE INDEX idx_orders_payment_method ON orders(payment_method);

-- Comentarios
COMMENT ON TABLE orders IS 'Almacena todas las transacciones de e-commerce con información de cliente, producto y financiera';
COMMENT ON COLUMN orders.order_number IS 'Identificador único secuencial de la orden';
COMMENT ON COLUMN orders.order_id IS 'Identificador original de la orden (ORD-XXXXX)';
COMMENT ON COLUMN orders.order_date IS 'Fecha en la que se realizó la orden';
COMMENT ON COLUMN orders.customer_id IS 'Referencia al cliente que realizó la compra';
COMMENT ON COLUMN orders.product_id IS 'Referencia al producto comprado';
COMMENT ON COLUMN orders.quantity IS 'Cantidad de unidades compradas';
COMMENT ON COLUMN orders.discount_percent IS 'Porcentaje de descuento aplicado (0-100)';
COMMENT ON COLUMN orders.total_sales IS 'Monto total de la venta en USD';
COMMENT ON COLUMN orders.shipping_cost IS 'Costo de envío en USD';
COMMENT ON COLUMN orders.profit IS 'Ganancia neta de la transacción (total_sales - costos)';
COMMENT ON COLUMN orders.payment_method IS 'Método de pago utilizado (Cash, Card, PayPal, etc.)';
COMMENT ON COLUMN orders.country IS 'País de entrega';
COMMENT ON COLUMN orders.region IS 'Región geográfica (North America, Europe, Asia Pacific, etc.)';

-- ============================================================
-- 4. VISTA: ESTADÍSTICAS AGREGADAS (Opcional)
-- ============================================================

CREATE VIEW v_orders_summary AS
SELECT 
    o.order_number,
    o.order_date,
    c.customer_name,
    c.customer_segment,
    p.product_name,
    p.product_category,
    o.quantity,
    o.total_sales,
    o.profit,
    o.country,
    o.region,
    (o.profit / NULLIF(o.total_sales, 0) * 100)::DECIMAL(5, 2) as margin_pct
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

COMMENT ON VIEW v_orders_summary IS 'Vista desnormalizada para consultas rápidas que combina orders, customers y products';

-- ============================================================
-- 5. RESTRICCIONES DE INTEGRIDAD REFERENCIAL
-- ============================================================

-- Las Foreign Keys ya están definidas en la tabla orders
-- Verificar que no hay orfandades
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer 
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE orders ADD CONSTRAINT fk_orders_product 
    FOREIGN KEY (product_id) REFERENCES products(product_id)
    ON DELETE RESTRICT ON UPDATE CASCADE;

-- ============================================================
-- 6. ESTADÍSTICAS INICIALES (después de cargar datos)
-- ============================================================

-- Crear tabla de estadísticas para rastrear cambios
CREATE TABLE IF NOT EXISTS data_statistics (
    stat_date TIMESTAMP DEFAULT NOW(),
    total_orders INTEGER,
    total_customers INTEGER,
    total_products INTEGER,
    total_revenue DECIMAL(15, 2),
    total_profit DECIMAL(15, 2),
    avg_profit_margin DECIMAL(5, 2)
);

-- ============================================================
-- 7. FUNCIÓN: Calcular ganancia por orden
-- ============================================================

CREATE OR REPLACE FUNCTION calculate_profit(
    total_sales DECIMAL,
    shipping_cost DECIMAL,
    discount_applied DECIMAL DEFAULT 0
) RETURNS DECIMAL AS $$
BEGIN
    RETURN total_sales - shipping_cost - discount_applied;
END;
$$ LANGUAGE plpgsql IMMUTABLE;

COMMENT ON FUNCTION calculate_profit IS 'Calcula la ganancia neta de una transacción';

-- ============================================================
-- 8. VERIFICAR ESTRUCTURA
-- ============================================================

-- Verificar tablas creadas
-- \dt

-- Verificar índices
-- \di

-- Verificar vistas
-- \dv

-- ============================================================
-- 9. INSTRUCCIONES POST-CREACIÓN
-- ============================================================

/*
DESPUÉS de ejecutar este script:

1. Importar datos del CSV:
   - Usar pgAdmin Import/Export Data
   - O usar comando COPY de PostgreSQL
   - O ejecutar script Python (cargar_datos.py)

2. Validar integridad de datos:
   SELECT COUNT(*) FROM orders;  -- Debe ser 2000
   SELECT COUNT(*) FROM customers;  -- Debe ser ~1534
   SELECT COUNT(*) FROM products;  -- Debe ser 40

3. Ejecutar ANALYZE para optimizar queries:
   ANALYZE;

4. Ejecutar queries.sql para análisis

*/

-- ============================================================
-- NOTA IMPORTANTE: 
-- Este script crea la estructura. Los datos deben importarse
-- después usando el CSV: global_ecommerce_sales.csv
-- ============================================================
