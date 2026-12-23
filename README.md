# Analizador de Ventas de un Comercio

## Descripción

Proyecto de análisis de datos desarrollado con PostgreSQL y SQL, orientado al análisis del desempeño comercial de un pequeño comercio.

El objetivo es transformar datos de ventas, productos y proveedores en información útil para evaluar ingresos, costos, rentabilidad y comportamiento de las ventas.

## Tecnologías utilizadas

- PostgreSQL
- SQL
- pgAdmin 4
- Git y GitHub

## Modelo de datos

La base de datos utiliza un modelo relacional compuesto por cuatro tablas:

- **Proveedores:** almacena la información de los proveedores.
- **Productos:** contiene los productos comercializados, sus categorías, precios y proveedor asociado.
- **Ventas:** registra las operaciones comerciales y sus métodos de pago.
- **Detalle de venta:** relaciona los productos con cada venta, registrando cantidades y precios unitarios.

### Diagrama entidad-relación

```mermaid
erDiagram
    PROVEEDORES ||--o{ PRODUCTOS : suministra
    PRODUCTOS ||--o{ DETALLE_VENTA : aparece_en
    VENTAS ||--|{ DETALLE_VENTA : contiene

    PROVEEDORES {
        integer id_proveedor PK
        varchar nombre
    }

    PRODUCTOS {
        integer id_producto PK
        varchar nombre
        varchar categoria
        integer id_proveedor FK
        numeric precio_compra
        numeric precio_venta
        date fecha_vencimiento
    }

    VENTAS {
        integer id_venta PK
        date fecha
        varchar metodo_pago
    }

    DETALLE_VENTA {
        integer id_venta PK, FK
        integer id_producto PK, FK
        integer cantidad
        numeric precio_unitario
    }
```

La tabla `detalle_venta` posee una clave primaria compuesta por `id_venta` e `id_producto`, además de claves foráneas que la vinculan con las tablas `ventas` y `productos`.
## Análisis realizados

Se desarrollaron consultas SQL para analizar:

1. **Indicadores generales:** cantidad de ventas, unidades comercializadas, ingresos y ticket promedio.
2. **Rentabilidad:** costos, ganancias brutas y margen de rentabilidad.
3. **Desempeño por producto:** unidades vendidas, ingresos y ganancias.
4. **Desempeño por categoría:** comparación de ingresos, costos y márgenes.
5. **Métodos de pago:** frecuencia de uso, ingresos y ticket promedio.
6. **Desempeño por proveedor:** análisis de las ventas de los productos asociados a cada proveedor.

## Principales resultados

- Ingresos totales: $24.400.
- Costos estimados: $16.400.
- Ganancia bruta estimada: $8.000.
- Margen bruto estimado: 32,79%.
- Categoría con mayores ingresos: Almacén.
- Categoría con mayor margen bruto: Bebidas.
- Producto con mayores ingresos: Yerba.

## Estructura del repositorio

```text
analizador-ventas-comercio/
│
├── database/
│   └── analizador_ventas_comercio.sql
│
├── README.md
│
└── analizador_ventas_consultas.sql
```

- `database/analizador_ventas_comercio.sql`: estructura de la base de datos, relaciones y datos de ejemplo.
- `analizador_ventas_consultas.sql`: consultas SQL para el análisis comercial.

## Consideraciones

Los costos se estiman utilizando los precios de compra actuales registrados en la tabla de productos. Por lo tanto, los resultados de rentabilidad no representan necesariamente los costos históricos de cada operación.

El proyecto utiliza un conjunto de datos de ejemplo con fines educativos y de práctica.

## Objetivo de aprendizaje

Aplicar herramientas de SQL y modelado relacional para resolver problemas de análisis comercial, obtener indicadores relevantes y comunicar conclusiones basadas en datos.
