# Memoria de Análisis — NexShop Group S.A.

**Proyecto:** Base de Datos para NexShop Group S.A.  
**Autor:** Juan Guerra Álvarez  
**Fecha:** 2026

-----

## 1. Introducción

NexShop Group S.A. es una empresa de distribución y venta al por menor con dos líneas de negocio: tienda online (nexshop.es) y tres tiendas físicas en Valencia, Madrid y Barcelona. La sede central está en Valencia e incluye el almacén central, el departamento de logística y el de compras.

El objetivo de este proyecto es diseñar e implementar una base de datos relacional que dé soporte a todas las operaciones de negocio descritas: gestión de productos y catálogo, ventas online y presenciales, logística, atención al cliente, fidelización y empleados.

-----

## 2. Entidades identificadas y justificación

### 2.1 SEDES

**Motivo:** Lo pide el cliente.  
El texto describe explícitamente cuatro ubicaciones: el almacén central de Valencia y tres tiendas físicas (Valencia, Madrid y Barcelona). El stock se controla por ubicación, los empleados están asignados a una sede y las transferencias de stock implican origen y destino. Sin esta entidad no es posible modelar ninguno de esos procesos.

**Atributos:** id_sede, nombre, tipo (tienda_fisica / almacen_central), ciudad, dirección, activa.

-----

### 2.2 EMPLEADOS

**Motivo:** Lo pide el cliente (email de Ana Ferrer).  
El texto menciona explícitamente: nombre, DNI, email corporativo, fecha de incorporación y sede asignada. Además se necesita saber qué empleado realizó cada venta presencial, qué agente gestiona cada ticket y quién autorizó cada transferencia de stock.

**Atributos:** id_empleado, nombre, apellidos, dni, email_corporativo, fecha_incorporacion, rol, id_sede (FK → sedes).

-----

### 2.3 CATEGORÍAS

**Motivo:** Lo pide el cliente.  
El texto describe una jerarquía de dos niveles: categoría → subcategoría. Ejemplo: Informática → Portátiles → Portátiles gaming. Se crea una tabla `categorias` y una tabla `subcategorias` con FK a categorías.

**Atributos categorias:** id_categoria, nombre.

-----

### 2.4 SUBCATEGORÍAS

**Motivo:** Lo pide el cliente.  
Segundo nivel de la jerarquía. Un producto pertenece a exactamente una subcategoría (“Un mismo producto nunca puede pertenecer a dos subcategorías distintas”).

**Atributos:** id_subcategoria, nombre, id_categoria (FK → categorias).

-----

### 2.5 PRODUCTOS

**Motivo:** Lo pide el cliente.  
Entidad central del sistema. El catálogo incluye más de 2.000 referencias. Cada producto tiene precio de venta (PVP), pertenece a una subcategoría y puede estar en varias sedes (gestionado mediante tabla de stock).

**Atributos:** id_producto, nombre, descripcion, referencia (UNIQUE), pvp_actual, id_subcategoria (FK), activo.

-----

### 2.6 HISTORIAL_PVP

**Motivo:** Lo pide el cliente.  
El texto dice: “Cada producto tiene un PVP que puede variar con el tiempo” y “el sistema debe ser capaz de mostrar el historial completo de precios”. Se decide crear una tabla separada de historial en lugar de un campo único, para no perder los precios anteriores. El PVP más reciente (fecha_fin = NULL) es el vigente.

**Atributos:** id_historial_pvp, id_producto (FK), pvp, fecha_inicio, fecha_fin.

-----

### 2.7 PROMOCIONES

**Motivo:** Lo pide el cliente.  
“El departamento de marketing lanza promociones periódicas que aplican un descuento porcentual sobre el PVP durante un rango de fechas concreto.” Un producto puede tener varias promociones y una promoción puede afectar a varios productos → relación N:M resuelta con tabla intermedia `producto_promocion`.

**Atributos promociones:** id_promocion, nombre, descripcion, descuento_pct, fecha_inicio, fecha_fin.  
**Atributos producto_promocion:** id_producto (FK), id_promocion (FK) → PK compuesta.

-----

### 2.8 PROVEEDORES

**Motivo:** Lo pide el cliente.  
“Los proveedores suministran los productos al almacén central. Cada proveedor tiene asignado un representante comercial de NexShop.”

**Atributos:** id_proveedor, nombre, cif, email, telefono, id_representante (FK → empleados).

-----

### 2.9 PRODUCTO_PROVEEDOR (histórico de condiciones)

**Motivo:** Lo pide el cliente.  
“Un mismo producto puede ser suministrado por más de un proveedor, y para cada combinación producto-proveedor se negocia un precio de coste y un plazo de entrega. Estos datos cambian periódicamente y es importante guardar el histórico.” Relación N:M con historial de condiciones. Se usa fecha_inicio / fecha_fin para identificar la condición vigente.

**Atributos:** id_producto_proveedor, id_producto (FK), id_proveedor (FK), precio_coste, plazo_entrega_dias, fecha_inicio, fecha_fin.

-----

### 2.10 STOCK

**Motivo:** Lo pide el cliente.  
“El stock de cada producto se controla por ubicación: cada tienda y el almacén central tienen su propio nivel de stock.” Relación N:M entre productos y sedes.

**Atributos:** id_stock, id_producto (FK), id_sede (FK), cantidad. UNIQUE (id_producto, id_sede).

-----

### 2.11 TRANSFERENCIAS_STOCK

**Motivo:** Lo pide el cliente.  
“Estas transferencias quedan registradas con fecha, origen, destino, producto, cantidad y el empleado que la autorizó.”

**Atributos:** id_transferencia, id_producto (FK), id_sede_origen (FK), id_sede_destino (FK), cantidad, fecha, id_empleado_autor (FK).

-----

### 2.12 CLIENTES

**Motivo:** Lo pide el cliente.  
Los clientes registrados online tienen: nombre, apellidos, email, contraseña y opcionalmente fecha de nacimiento (para promociones de cumpleaños). Se guarda la contraseña como hash (no en claro).

**Atributos:** id_cliente, nombre, apellidos, email (UNIQUE), password_hash, fecha_nacimiento, fecha_registro, activo.

-----

### 2.13 DIRECCIONES_CLIENTE

**Motivo:** Lo pide el cliente.  
“Un cliente puede tener múltiples direcciones guardadas: domicilio, trabajo u otras. Cada dirección tiene calle, número, piso, código postal, ciudad y país.”

**Atributos:** id_direccion, id_cliente (FK), tipo, calle, numero, piso, codigo_postal, ciudad, pais.

-----

### 2.14 PEDIDOS (online)

**Motivo:** Lo pide el cliente.  
Los pedidos online son el núcleo del canal e-commerce. Incluyen la dirección de entrega elegida por el cliente, fecha, estado y total. El campo `puntos_canjeados` gestiona el uso del programa de fidelización en el momento del pedido.

**Atributos:** id_pedido, id_cliente (FK), id_direccion (FK), fecha_pedido, estado, total, puntos_canjeados.

-----

### 2.15 LINEAS_PEDIDO

**Motivo:** Lo propongo yo (lógica estándar de diseño relacional).  
Un pedido contiene varios productos en distintas cantidades. Es un patrón maestro-detalle imprescindible. Se guarda el PVP unitario en el momento de la compra (no el PVP actual del producto, que puede haber cambiado).

**Atributos:** id_linea_pedido, id_pedido (FK), id_producto (FK), cantidad, pvp_unitario, descuento_pct.

-----

### 2.16 ENVIOS

**Motivo:** Lo pide el cliente.  
“Un pedido puede generar varios envíos, y cada envío tiene su propio número de seguimiento, transportista y fecha estimada de entrega.” Cada envío sale de un almacén concreto.

**Atributos:** id_envio, id_pedido (FK), id_sede_almacen (FK), numero_seguimiento, transportista, fecha_estimada, fecha_entrega_real, estado.

-----

### 2.17 LINEAS_ENVIO

**Motivo:** Lo propongo yo (necesario para envíos parciales).  
Si un pedido se divide en varios envíos parciales, cada envío incluye un subconjunto de líneas del pedido. Esta tabla resuelve la relación N:M entre envíos y líneas de pedido, e incluye la cantidad enviada en cada paquete.

**Atributos:** id_linea_envio, id_envio (FK), id_linea_pedido (FK), cantidad_enviada.

-----

### 2.18 VENTAS_PRESENCIALES

**Motivo:** Lo pide el cliente.  
“Cuando se realiza una venta presencial, se genera un ticket de venta (no un pedido online).” Se decide usar **tabla separada** (ver pregunta de reflexión 2). El campo `id_cliente` es nullable para permitir ventas a clientes no registrados.

**Atributos:** id_venta, id_sede (FK), id_cliente (FK nullable), id_empleado (FK), fecha_venta, total.

-----

### 2.19 LINEAS_VENTA_PRESENCIAL

**Motivo:** Lo propongo yo (mismo patrón maestro-detalle que pedidos online).  
Las ventas presenciales también tienen productos y cantidades.

**Atributos:** id_linea_venta, id_venta (FK), id_producto (FK), cantidad, pvp_unitario, descuento_pct.

-----

### 2.20 DEVOLUCIONES_PRESENCIALES

**Motivo:** Lo pide el cliente.  
“Si el cliente quiere devolver algo comprado en tienda, se gestiona con un documento de devolución vinculado al ticket original.”

**Atributos:** id_devolucion, id_venta (FK), id_empleado (FK), fecha, motivo.  
Tabla `lineas_devolucion_presencial` para los productos devueltos.

-----

### 2.21 TICKETS_ATENCION

**Motivo:** Lo pide el cliente.  
“Cada ticket tiene un asunto, una descripción, la fecha de apertura, el estado y el agente que lo gestiona. Un ticket puede estar relacionado con un pedido concreto, aunque no siempre es así.”

**Atributos:** id_ticket, id_cliente (FK nullable), id_pedido (FK nullable), id_agente (FK → empleados), asunto, descripcion, fecha_apertura, estado, fecha_cierre, nota_resolucion.

-----

### 2.22 VALORACIONES

**Motivo:** Lo pide el cliente (email de Ana Ferrer).  
“Los clientes registrados pueden puntuar (1 a 5) y dejar un comentario. Solo se puede valorar una vez por producto.” Se impone UNIQUE (id_cliente, id_producto). El campo `verificada` distingue valoraciones de compra confirmada de las históricas sin compra.

**Atributos:** id_valoracion, id_cliente (FK), id_producto (FK), puntuacion (CHECK 1-5), comentario, fecha, verificada.

-----

### 2.23 MOVIMIENTOS_PUNTOS

**Motivo:** Lo pide el cliente (email de Ana Ferrer).  
“Necesitamos guardar cada movimiento de puntos: cuando se ganaron, en qué pedido, cuántos, y si fueron ganados o canjeados.” El saldo actual se calcula siempre desde el histórico sumando ganados y restando canjeados.

**Atributos:** id_movimiento, id_cliente (FK), id_pedido (FK nullable), tipo (ganado/canjeado), puntos, fecha, concepto.

-----

## 3. Relaciones N:M y cómo se han resuelto

|Relación N:M           |Tabla intermedia         |Atributos extra                                   |
|-----------------------|-------------------------|--------------------------------------------------|
|Producto ↔ Promoción   |`producto_promocion`     |—                                                 |
|Producto ↔ Proveedor   |`producto_proveedor`     |precio_coste, plazo_entrega_dias, historial fechas|
|Producto ↔ Sede (stock)|`stock`                  |cantidad                                          |
|Pedido ↔ Producto      |`lineas_pedido`          |cantidad, pvp_unitario, descuento_pct             |
|Venta ↔ Producto       |`lineas_venta_presencial`|cantidad, pvp_unitario, descuento_pct             |
|Envío ↔ Línea pedido   |`lineas_envio`           |cantidad_enviada                                  |

-----

## 4. Preguntas de reflexión obligatorias

### Pregunta 1: ¿Cómo has modelado que un pedido online puede generar varios envíos?

Se ha creado una tabla `envios` relacionada con `pedidos` mediante FK (1:N: un pedido puede tener varios envíos). Cada envío tiene su propio número de seguimiento, transportista, almacén de origen y fecha estimada.

Para el reparto parcial, se ha creado adicionalmente la tabla `lineas_envio`, que vincula cada envío con las líneas concretas del pedido que incluye, junto con la cantidad enviada en ese paquete. Esto permite que una línea de pedido se reparta en varios envíos si es necesario (por ejemplo, 3 unidades: 2 desde Valencia y 1 desde Madrid).

Esta solución es más flexible que simplemente poner un FK de envío en la línea de pedido, ya que permite envíos verdaderamente parciales a nivel de producto.

-----

### Pregunta 2: ¿Una sola tabla o dos tablas para ventas presenciales y pedidos online?

Se ha optado por **dos tablas separadas**: `pedidos` para las ventas online y `ventas_presenciales` para las ventas en tienda.

**Ventajas de dos tablas:**

- Cada tabla tiene únicamente los campos que necesita. Los pedidos online tienen dirección de entrega y el campo de puntos canjeados, mientras que las ventas presenciales tienen sede y empleado vendedor.
- Se evita tener muchos campos nullable o columnas “fantasma” que solo aplican a uno de los dos canales.
- Las consultas y reglas de negocio son más claras y menos propensas a errores.
- Se mantiene la separación conceptual que el cliente ya tiene (“no un pedido online”).

**Inconvenientes:**

- Si se quiere un informe global de todas las ventas (online + presencial) hay que hacer UNION o una vista.
- Algo de duplicación en la estructura de líneas (lineas_pedido y lineas_venta_presencial son muy similares).

La decisión se justifica porque el texto deja claro que son procesos con lógica muy diferente, y el cliente los trata como entidades distintas.

-----

### Pregunta 3: ¿Cómo diferencias el histórico de precios del histórico de promociones?

Son dos mecanismos diferentes con propósitos distintos:

- **`historial_pvp`**: Registra los cambios en el precio base del producto a lo largo del tiempo. Cada fila tiene fecha_inicio y fecha_fin; la vigente tiene fecha_fin = NULL. Esto responde a la pregunta “¿cuánto costaba este producto en enero de 2023?”.
- **`promociones` + `producto_promocion`**: Registran descuentos temporales expresados como porcentaje sobre el PVP base, aplicados durante un rango de fechas concreto. Una promoción puede afectar a varios productos y un producto puede haber tenido varias promociones. Esto responde a la pregunta “¿qué descuento tenía este producto durante el Black Friday?”.

La separación es importante: el PVP base puede cambiar sin haber ninguna promoción activa, y puede haber una promoción del 15% sobre el PVP actual sin que el PVP base haya cambiado.

-----

### Pregunta 4: ¿Guardas un campo saldo_actual en la tabla de clientes?

No se guarda un campo `saldo_actual` en la tabla de clientes. El texto dice explícitamente: “El saldo actual de puntos de cada cliente tiene que poder calcularse siempre desde el histórico de movimientos.”

Esto implica que el saldo siempre se calcula dinámicamente con una consulta agregada sobre `movimientos_puntos`:

```sql
SELECT SUM(CASE WHEN tipo = 'ganado' THEN puntos ELSE -puntos END) AS saldo
FROM movimientos_puntos
WHERE id_cliente = ?;
```

**¿Por qué no guardar saldo_actual?**

- Evita inconsistencias: si se guarda en dos sitios (saldo en cliente y en el historial), podría desincronizarse.
- El histórico completo es la fuente de verdad, tal como pide el cliente.
- Si se quiere optimizar para grandes volúmenes, se puede crear una vista o un campo calculado como capa de presentación, sin alterar el modelo base.

-----

### Pregunta 5: ¿Cómo prevés que un cliente sin cuenta pueda vincularse después?

La tabla `ventas_presenciales` tiene el campo `id_cliente` como nullable. Cuando un cliente compra sin registrarse, se registra la venta con `id_cliente = NULL`.

Cuando ese cliente se registra más tarde y solicita que se le vincule el historial presencial, el procedimiento sería: identificar sus ventas presenciales (por fecha, sede, importe o cualquier dato que recuerde) y actualizar el campo `id_cliente` en esos registros con su nuevo ID de cliente.

Este diseño es simple y directo. La desventaja (mencionada en el texto como “nos da bastantes problemas”) es que sin datos del cliente en el momento de la venta no hay forma automática de hacer esa vinculación: siempre requiere intervención manual o que el cliente facilite los datos de la compra.

Una posible mejora futura sería añadir un campo `email_provisional` en `ventas_presenciales` para los casos en que el vendedor recoja el email en caja aunque el cliente no se registre formalmente.

-----

### Pregunta 6: ¿Hay algún requisito que hayas decidido NO implementar o simplificar?

Se ha **simplificado** el tratamiento de las devoluciones online. El texto indica que “las devoluciones online se gestionan como una incidencia en atención al cliente y generan un envío de recogida”. En el modelo actual esto se cubre parcialmente: la incidencia queda en `tickets_atencion` y el envío de recogida podría modelarse con un registro en `envios` con estado ‘devuelto’. Sin embargo, no se ha creado una entidad específica `devoluciones_online` porque el texto no especifica atributos adicionales propios de ella más allá del ticket y el envío de recogida.

Si en el futuro fuera necesario gestionar reembolsos, créditos o trazabilidad detallada de las devoluciones online, se recomendaría crear dicha entidad.

-----

## 5. Diagrama Entidad-Relación

Ver archivo `diagrama_er.png` en la carpeta `docs/`.

-----

## 6. Modelo Relacional (notación textual)

```
sedes (id_sede PK, nombre, tipo, ciudad, direccion, activa)

empleados (id_empleado PK, nombre, apellidos, dni UNIQUE, email_corporativo UNIQUE,
           fecha_incorporacion, rol, id_sede FK→sedes)

categorias (id_categoria PK, nombre)

subcategorias (id_subcategoria PK, nombre, id_categoria FK→categorias)

productos (id_producto PK, nombre, descripcion, referencia UNIQUE, pvp_actual,
           id_subcategoria FK→subcategorias, activo)

historial_pvp (id_historial_pvp PK, id_producto FK→productos, pvp,
               fecha_inicio, fecha_fin)

promociones (id_promocion PK, nombre, descripcion, descuento_pct, fecha_inicio, fecha_fin)

producto_promocion (id_producto FK→productos, id_promocion FK→promociones)
                    [PK compuesta: (id_producto, id_promocion)]

proveedores (id_proveedor PK, nombre, cif UNIQUE, email, telefono,
             id_representante FK→empleados)

producto_proveedor (id_producto_proveedor PK, id_producto FK→productos,
                    id_proveedor FK→proveedores, precio_coste, plazo_entrega_dias,
                    fecha_inicio, fecha_fin)

stock (id_stock PK, id_producto FK→productos, id_sede FK→sedes, cantidad)
       [UNIQUE: (id_producto, id_sede)]

transferencias_stock (id_transferencia PK, id_producto FK→productos,
                      id_sede_origen FK→sedes, id_sede_destino FK→sedes,
                      cantidad, fecha, id_empleado_autor FK→empleados)

clientes (id_cliente PK, nombre, apellidos, email UNIQUE, password_hash,
          fecha_nacimiento, fecha_registro, activo)

direcciones_cliente (id_direccion PK, id_cliente FK→clientes, tipo, calle,
                     numero, piso, codigo_postal, ciudad, pais)

pedidos (id_pedido PK, id_cliente FK→clientes, id_direccion FK→direcciones_cliente,
         fecha_pedido, estado, total, puntos_canjeados)

lineas_pedido (id_linea_pedido PK, id_pedido FK→pedidos,
               id_producto FK→productos, cantidad, pvp_unitario, descuento_pct)

envios (id_envio PK, id_pedido FK→pedidos, id_sede_almacen FK→sedes,
        numero_seguimiento UNIQUE, transportista, fecha_estimada,
        fecha_entrega_real, estado)

lineas_envio (id_linea_envio PK, id_envio FK→envios,
              id_linea_pedido FK→lineas_pedido, cantidad_enviada)

ventas_presenciales (id_venta PK, id_sede FK→sedes, id_cliente FK→clientes nullable,
                     id_empleado FK→empleados, fecha_venta, total)

lineas_venta_presencial (id_linea_venta PK, id_venta FK→ventas_presenciales,
                         id_producto FK→productos, cantidad, pvp_unitario, descuento_pct)

devoluciones_presenciales (id_devolucion PK, id_venta FK→ventas_presenciales,
                           id_empleado FK→empleados, fecha, motivo)

lineas_devolucion_presencial (id_linea_devolucion PK,
                              id_devolucion FK→devoluciones_presenciales,
                              id_producto FK→productos, cantidad)

tickets_atencion (id_ticket PK, id_cliente FK→clientes nullable,
                  id_pedido FK→pedidos nullable, id_agente FK→empleados,
                  asunto, descripcion, fecha_apertura, estado,
                  fecha_cierre, nota_resolucion)

valoraciones (id_valoracion PK, id_cliente FK→clientes, id_producto FK→productos,
              puntuacion, comentario, fecha, verificada)
              [UNIQUE: (id_cliente, id_producto)]

movimientos_puntos (id_movimiento PK, id_cliente FK→clientes,
                    id_pedido FK→pedidos nullable, tipo, puntos, fecha, concepto)
```