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

La base de datos está organizada en cuatro tablas relacionadas:

- **Productos:** información de los productos, categorías, precios y proveedores.
- **Proveedores:** información de los proveedores.
- **Ventas:** registro de las operaciones comerciales.
- **Detalle de venta:** detalle de los productos y cantidades correspondientes a cada venta.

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

- `analizador_ventas_consultas.sql`: consultas SQL utilizadas para el análisis.

## Consideraciones

Los costos se estiman utilizando los precios de compra actuales registrados en la tabla de productos. Por lo tanto, los resultados de rentabilidad no representan necesariamente los costos históricos de cada operación.

El proyecto utiliza un conjunto de datos de ejemplo con fines educativos y de práctica.

## Objetivo de aprendizaje

Aplicar herramientas de SQL y modelado relacional para resolver problemas de análisis comercial, obtener indicadores relevantes y comunicar conclusiones basadas en datos.
