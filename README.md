# NexShop Group S.A. — Base de Datos

**Autor:** Juan Guerra Álvarez   
**Nivel:** Intermedio-Avanzado

-----

## Descripción del proyecto

Base de datos relacional diseñada e implementada desde cero para **NexShop Group S.A.**, empresa de distribución y venta al por menor con sede en Valencia. Opera una tienda online (nexshop.es) y tres tiendas físicas en Valencia, Madrid y Barcelona, con un catálogo de más de 2.000 referencias de productos.

El modelo cubre: gestión de catálogo con categorías/subcategorías, ventas online y presenciales, logística de envíos parciales, atención al cliente, programa de fidelización por puntos y control de stock por sede.

-----

## Estructura del repositorio

```
mi-proyecto-nexshop/
├── README.md
├── docs/
│   ├── memoria.md              ← Análisis, justificaciones y preguntas de reflexión
│   ├── diagrama_er.png         ← Diagrama Entidad-Relación
│   └── modelo_relacional.pdf   ← Notación relacional completa
├── sql/
│   ├── schema.sql              ← CREATE TABLE con PKs, FKs y restricciones CHECK
│   └── datos.sql               ← INSERT con datos realistas para pruebas
└── consultas/
    └── consultas.sql           ← 14 consultas comentadas
```

-----

## Tablas del modelo (resumen)

|Tabla                                        |Descripción                                 |
|---------------------------------------------|--------------------------------------------|
|sedes                                        |Almacén central y tiendas físicas           |
|empleados                                    |Personal asignado a cada sede               |
|categorias / subcategorias                   |Jerarquía de categorías del catálogo        |
|productos                                    |Catálogo completo de referencias            |
|historial_pvp                                |Histórico de cambios de precio base         |
|promociones / producto_promocion             |Descuentos por periodo (N:M)                |
|proveedores / producto_proveedor             |Suministradores con historial de condiciones|
|stock                                        |Nivel de existencias por producto y sede    |
|transferencias_stock                         |Movimientos entre ubicaciones               |
|clientes                                     |Clientes registrados online                 |
|direcciones_cliente                          |Múltiples direcciones por cliente           |
|pedidos / lineas_pedido                      |Ventas online con detalle de productos      |
|envios / lineas_envio                        |Envíos parciales con seguimiento            |
|ventas_presenciales / lineas_venta_presencial|Ventas en tienda física                     |
|devoluciones_presenciales                    |Devoluciones en tienda                      |
|tickets_atencion                             |Incidencias de atención al cliente          |
|valoraciones                                 |Sistema de reseñas (1-5 estrellas)          |
|movimientos_puntos                           |Programa de fidelización                    |