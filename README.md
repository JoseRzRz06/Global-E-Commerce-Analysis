# Global E-Commerce Analysis - Proyecto de Análisis de Datos

## 📊 Descripción del Proyecto

Análisis completo de 2,000 transacciones de e-commerce global (enero 2023 - diciembre 2025) a través de 20 países. El proyecto demuestra habilidades avanzadas en **SQL, normalización de bases de datos y análisis de negocio**.

### Objetivos Alcanzados

- ✅ Normalización de datos desnormalizados (2,000 registros → 3 tablas relacionadas)
- ✅ Creación de 5 análisis complejos con JOINs y agregaciones
- ✅ Generación de insights de negocio accionables
- ✅ Documentación profesional para reproducibilidad

---

## 📁 Estructura del Proyecto

```
Global-E-Commerce-Analysis/
├── README.md                 # Este archivo
├── queries.sql               # Todas las queries SQL
├── database_schema.sql       # Script de creación de tablas
├── data/
│   └── global_ecommerce_sales.csv  # Datos originales (2,000 registros)
└── analysis_results/         # Resultados de cada query
```

---

## 🗄️ Arquitectura de la Base de Datos

### Tablas Creadas

**1. CUSTOMERS (1,534 clientes únicos)**

```sql
- customer_id (PK)
- customer_name
- customer_segment (Consumer/Corporate)
```

**2. PRODUCTS (40 productos únicos)**

```sql
- product_id (PK)
- product_name
- product_category
- unit_price
```

**3. ORDERS (2,000 transacciones)**

```sql
- order_number (PK)
- order_id
- order_date
- customer_id (FK)
- product_id (FK)
- quantity
- discount_percent
- total_sales
- shipping_cost
- profit
- payment_method
- country
- region
```

---

## 🔍 Análisis Realizados

### Query 1: Top 5 Productos Más Rentables

**Propósito:** Identificar los SKUs que generan mayor ganancia

**Resultado Principal:**

- Standing Desk Converter: $22,560.56 ganancia (93 ventas)
- Mesh Back Task Chair: $20,055.44 ganancia (93 ventas)
- Ergonomic Office Chair: $19,981.98 ganancia (59 ventas)

**Skills Demostrados:** LEFT JOIN, GROUP BY, SUM, COUNT, ROUND, ORDER BY

---

### Query 2: Top 10 Clientes por Ingresos

**Propósito:** Segmentar clientes por valor de compra

**Resultado Principal:**

- Priya Jackson (Consumer): $3,836.46 en ingresos, 2 compras
- Hanna Jones (Corporate): $3,813.98 en ingresos, 1 compra
- Sarah Chen (Consumer): $3,184.56 en ingresos, 2 compras

**Skills Demostrados:** JOINs múltiples, HAVING, AVG, GROUP BY

---

### Query 3: Análisis de Ventas por País (Top 10)

**Propósito:** Identificar mercados geográficos más rentables

**Resultado Principal:**

- México: $15,949.44 ganancia (margen 33.78%)
- Canadá: $15,320.95 ganancia (margen 33.80%)
- Estados Unidos: $13,979.70 ganancia (margen 33.82%)

**Skills Demostrados:** Cálculos de márgenes, GROUP BY múltiples columnas

---

### Query 4: Rentabilidad por Categoría de Producto

**Propósito:** Identificar categorías con mejor desempeño

**Resultado Principal:**
| Categoría | Ganancia Total | Margen % |
|-----------|----------------|----------|
| Furniture | $81,171.57 | 31.67% |
| Technology | $48,268.65 | 34.60% |
| Clothing & Accessories | $26,112.94 | 37.64% |
| Office Supplies | $3,319.16 | 17.12% |

**Skills Demostrados:** Análisis comparativo, cálculos de márgenes

---

### Query 5: Tendencia de Ventas Mensual

**Propósito:** Identificar patrones estacionales

**Resultado Principal:**

- Octubre 2025: $5,580.52 ganancia (mejor mes)
- Agosto 2025: $3,822.11 ganancia (peor mes)
- Promedio anual: ~$4,600 ganancia/mes

**Skills Demostrados:** DATE_TRUNC, análisis temporal

---

## 💡 Key Insights de Negocio

1. **Furniture es el motor de ingresos**: Representa el 54% de la ganancia total ($81K)
2. **Mercados estratégicos**: México, Canadá y USA generan 31% de ganancias globales
3. **Margen vs. Volumen**: Office Supplies tiene bajo margen (17%) a pesar de alto volumen
4. **Clientes de alto valor**: El 5% de clientes generan ~20% de ingresos
5. **Estacionalidad**: Octubre es el mes más fuerte; agosto necesita promociones

---

## 🛠️ Stack Técnico

- **Base de Datos:** PostgreSQL 15+
- **Herramienta:** pgAdmin 4
- **Lenguaje:** SQL (DDL, DML, Análisis)
- **Conceptos Avanzados:**
  - Normalización (3NF)
  - Foreign Keys y Referential Integrity
  - JOINs complejos (LEFT JOIN)
  - Window Functions (ROW_NUMBER)
  - Agregaciones (COUNT, SUM, AVG)
  - Date Functions (DATE_TRUNC)

---

## 📈 Cómo Usar Este Proyecto

### Requisitos

- PostgreSQL 12+
- pgAdmin 4 o cualquier cliente SQL
- El archivo CSV: `global_ecommerce_sales.csv`

### Pasos de Implementación

1. **Crear la base de datos:**

```sql
CREATE DATABASE global_ecommerce;
```

2. **Ejecutar script de creación de tablas:**

```bash
psql -U postgres -d global_ecommerce -f database_schema.sql
```

3. **Importar datos:**

```bash
# Usar el script Python incluido o importar manualmente en pgAdmin
python cargar_datos.py
```

4. **Ejecutar queries de análisis:**

```bash
psql -U postgres -d global_ecommerce -f queries.sql
```

---

## 📊 Métricas Clave del Proyecto

| Métrica                | Valor       |
| ---------------------- | ----------- |
| Total de Transacciones | 2,000       |
| Clientes Únicos        | 1,534       |
| Productos Únicos       | 40          |
| Categorías             | 4           |
| Países                 | 20          |
| Ingresos Totales       | $484,274.68 |
| Ganancia Total         | $169,800.27 |
| Margen Promedio        | 35.07%      |

---

## 🚀 Mejoras Futuras

- [ ] Dashboard interactivo con Power BI o Tableau
- [ ] Predicción de demanda con Machine Learning
- [ ] Análisis de cohort de clientes
- [ ] Automatización de reportes mensuales
- [ ] API REST para consultas dinámicas

---

## 👤 Sobre Este Proyecto

**Desarrollado por:** José Raúl Ruiz Ramírez
**Fecha:** Mayo 2026
**Duración:** Proyecto de aprendizaje acelerado (40 días)
**Objetivo:** Transición a rol de Analista de Datos

### Cómo Contactarme

- LinkedIn: https://www.linkedin.com/in/joserzrz06
- Email: jrruizr06@gmail.com
- GitHub: https://github.com/JoseRzRz06

---

## 📝 Notas Técnicas

### Decisiones de Diseño

1. **Normalización 3NF:** Separé los datos en 3 tablas (Customers, Products, Orders) para eliminar redundancia y facilitar mantenimiento.

2. **Primary Keys Auto-incrementadas:** Usé ROW_NUMBER() para crear PKs únicos en lugar de usar order_id duplicado.

3. **LEFT JOINs:** Elegí LEFT JOINs para preservar todas las órdenes incluso si faltaban referencias.

4. **Análisis con HAVING:** Usé HAVING para filtrar datos agregados después del GROUP BY.

### Challenges Resueltos

- ✅ **Encoding de CSV:** Problema solucionado con Python/pandas para manejar UTF-8 con BOM
- ✅ **Duplicados de datos:** Eliminados con DISTINCT ON para tablas customer y product
- ✅ **Múltiples JOINs:** Optimizados con índices en Foreign Keys

---

## 📜 Licencia

Este proyecto es de código abierto para propósitos educativos y de portafolio.

---

**Last Updated:** Mayo 21, 2026
