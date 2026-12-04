# Gestion de Pedidos y Productos en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** desarrollado a partir del proceso de normalizacion (0FN, 1FN, 2FN y 3FN) aplicado a un sistema de pedidos, clientes, direcciones, productos, categorias y envios.

## En Que Consiste el Trabajo

El trabajo consiste en transformar el modelo de datos desnormalizado en un esquema relacional en **Tercera Forma Normal (3FN)** e implementarlo en SQL para administrar la estructura y los datos del sistema:

- **Definicion de estructura (DDL):** Creacion de la base de datos `ecommerce_3fn` y de sus 7 tablas (`Cliente`, `Direcciones`, `Categoria`, `Producto`, `Transportistas`, `Pedido` y `Detalle_Pedido`), definiendo claves primarias (`PK`), claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para mantener la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre clientes, direcciones de entrega, categorias, productos, transportistas, ordenes y detalle de productos solicitados.
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros, uso de alias (`AS`), obtencion de valores sin repetir, filtrado por condiciones lógicas, rangos, patrones (`LIKE`) y verificacion de nulos, junto con el ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de estados de pedidos y stock de productos, y eliminacion puntual de registros en `Detalle_Pedido` manteniendo la coherencia del modelo.

## Objetivo del Repositorio

Servir como respaldo y guia practica de implementacion SQL y manipulacion de datos sobre un modelo relacional normalizado en 3FN listo para ejecutarse y verificarse en un motor SQL.


<img width="341" height="75" alt="4" src="https://github.com/user-attachments/assets/5deb062a-0e12-4823-92d6-61b1ae910fb3" />

