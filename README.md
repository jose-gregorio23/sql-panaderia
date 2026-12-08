# Base de datos — Panadería

Modelo relacional y consultas de análisis para una panadería: clientes, productos, proveedores, ventas y detalle de ventas.

Trabajo desarrollado en el curso **Database Foundations** de SENATI. Se completó el modelo con las restricciones que faltaban (claves primarias, claves foráneas y tipos de dato) y se agregaron consultas de negocio y de control de calidad de datos.

## Contenido

| Archivo | Descripción |
| --- | --- |
| `schema.sql` | Creación de la base de datos y las cinco tablas con sus relaciones |
| `seed.sql` | Datos de ejemplo: 15 clientes, 15 productos, 15 proveedores y 15 ventas |
| `consultas.sql` | Consultas de análisis: ventas por día, productos más vendidos, ingresos por categoría, clientes frecuentes y control de calidad |

## Modelo

```text
clientes 1 ──── N ventas 1 ──── N detalle_ventas N ──── 1 productos
proveedores (tabla independiente: abastecimiento)
```

- Una **venta** pertenece a un cliente y tiene un total.
- El **detalle** guarda cada producto vendido, su cantidad y el precio unitario al momento de la venta.
- Los **proveedores** se registran aparte porque el abastecimiento no forma parte de la venta.

## Cómo ejecutarlo

```bash
mysql -u root -p < schema.sql
mysql -u root -p panaderia < seed.sql
mysql -u root -p panaderia < consultas.sql
```

Funciona en MySQL 8 y MariaDB 10.4+. Las consultas usan SQL estándar; para Oracle solo cambian los tipos de dato y la forma de concatenar texto.

## Consultas destacadas

- **Ventas por día:** usa `GROUP BY` y `SUM` para ver la recaudación diaria.
- **Productos más vendidos:** une `detalle_ventas` con `productos` y ordena por cantidad e ingresos.
- **Ingresos por categoría:** agrupa por categoría para saber qué línea del negocio pesa más.
- **Clientes frecuentes:** suma el gasto por cliente con `JOIN` y `HAVING`.
- **Productos sin ventas:** `LEFT JOIN` con `IS NULL` para detectar stock detenido.
- **Control de calidad:** detecta ventas cuyo total no coincide con la suma de su detalle.

## Nota sobre los datos

Los datos de ejemplo vienen del trabajo original. Algunas ventas tienen un total que no coincide exactamente con la suma de su detalle; la consulta de control de calidad existe justamente para detectar esos casos.

## Autor

**José Gregorio Rodríguez Rincón** — Estudiante de Ingeniería de Software con IA, SENATI.
