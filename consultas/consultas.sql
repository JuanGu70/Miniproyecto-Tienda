-- =============================================================
--  NexShop Group S.A. — consultas.sql
--  Bateria de 14 consultas con comentarios explicativos
-- =============================================================
USE nexshop;

-- ---------------------------------------------------------------
-- CONSULTA 1: Todos los empleados del sistema
-- Muestra el listado completo de empleados de NexShop. Util para
-- el departamento de RRHH y para auditorias internas.
-- ---------------------------------------------------------------
SELECT * FROM empleados;


-- ---------------------------------------------------------------
-- CONSULTA 2: Nombre, email y fecha de registro de clientes
-- Muestra solo los datos de contacto principales de los clientes
-- registrados. Util para el equipo de atencion al cliente y CRM.
-- ---------------------------------------------------------------
SELECT nombre, apellidos, email, fecha_registro
FROM clientes;


-- ---------------------------------------------------------------
-- CONSULTA 3: Pedidos con estado 'pendiente'
-- Filtra los pedidos que aun no han sido procesados. Permite al
-- departamento de logistica priorizar la preparacion de envios.
-- ---------------------------------------------------------------
SELECT id_pedido, id_cliente, fecha_pedido, total
FROM pedidos
WHERE estado = 'pendiente';


-- ---------------------------------------------------------------
-- CONSULTA 4: Productos cuyo nombre contiene 'pro' (LIKE patron)
-- Busca cualquier producto que incluya la palabra "pro" en su nombre,
-- util para localizar rapidamente gamas premium del catalogo.
-- ---------------------------------------------------------------
SELECT id_producto, nombre, referencia, pvp_actual
FROM productos
WHERE nombre LIKE '%pro%';


-- ---------------------------------------------------------------
-- CONSULTA 5: Clientes cuyo nombre empieza por 'A' (LIKE inicio)
-- Filtra clientes por inicial del nombre. Util para busquedas rapidas
-- o para segmentar envios de marketing por orden alfabetico.
-- ---------------------------------------------------------------
SELECT id_cliente, nombre, apellidos, email
FROM clientes
WHERE nombre LIKE 'A%';


-- ---------------------------------------------------------------
-- CONSULTA 6: Pedidos realizados entre dos fechas (BETWEEN fechas)
-- Devuelve los pedidos del segundo trimestre de 2024.
-- Util para informes de ventas por periodo o para auditorias.
-- ---------------------------------------------------------------
SELECT id_pedido, id_cliente, fecha_pedido, estado, total
FROM pedidos
WHERE fecha_pedido BETWEEN '2024-04-01' AND '2024-06-30';


-- ---------------------------------------------------------------
-- CONSULTA 7: Productos con PVP entre 100 y 500 euros (BETWEEN numerico)
-- Filtra el catalogo por rango de precio. Permite al equipo de
-- marketing identificar la gama media del catalogo.
-- ---------------------------------------------------------------
SELECT nombre, referencia, pvp_actual
FROM productos
WHERE pvp_actual BETWEEN 100.00 AND 500.00
ORDER BY pvp_actual;


-- ---------------------------------------------------------------
-- CONSULTA 8: Lineas de pedido con cantidad superior a 1 unidad
-- Detecta lineas donde el cliente compro mas de un articulo del mismo
-- producto. Util para analisis de comportamiento de compra.
-- ---------------------------------------------------------------
SELECT id_linea_pedido, id_pedido, id_producto, cantidad, pvp_unitario
FROM lineas_pedido
WHERE cantidad > 1;


-- ---------------------------------------------------------------
-- CONSULTA 9: Pedidos ordenados del mas antiguo al mas reciente (ASC)
-- Visualiza el historial de pedidos en orden cronologico ascendente.
-- Util para seguimiento de la evolucion de las ventas online.
-- ---------------------------------------------------------------
SELECT id_pedido, id_cliente, fecha_pedido, estado, total
FROM pedidos
ORDER BY fecha_pedido ASC;


-- ---------------------------------------------------------------
-- CONSULTA 10: Productos ordenados de mayor a menor precio (DESC)
-- Lista el catalogo de productos de mas caro a mas barato.
-- Permite identificar rapidamente la gama alta del surtido.
-- ---------------------------------------------------------------
SELECT nombre, referencia, pvp_actual
FROM productos
ORDER BY pvp_actual DESC;


-- ---------------------------------------------------------------
-- CONSULTA 11: Clientes ordenados alfabeticamente por apellidos (A-Z)
-- Lista los clientes en orden alfabetico por apellido.
-- Util para generar listados formales o reportes de CRM.
-- ---------------------------------------------------------------
SELECT nombre, apellidos, email
FROM clientes
ORDER BY apellidos ASC, nombre ASC;


-- ---------------------------------------------------------------
-- CONSULTA 12: Actualizar el estado de un pedido concreto (UPDATE)
-- Marca el pedido #6 como 'entregado' una vez el transportista
-- confirma la entrega al cliente. Operacion habitual en logistica.
-- ---------------------------------------------------------------
UPDATE pedidos
SET estado = 'entregado'
WHERE id_pedido = 6;


-- ---------------------------------------------------------------
-- CONSULTA 13: Modificar el email de un cliente por su ID (UPDATE + WHERE)
-- Actualiza el email de contacto del cliente con id_cliente = 9.
-- Operacion habitual cuando un cliente solicita cambio de email.
-- ---------------------------------------------------------------
UPDATE clientes
SET email = 'ignacio.molina.nuevo@gmail.com'
WHERE id_cliente = 9;


-- ---------------------------------------------------------------
-- CONSULTA 14: Nombre del cliente junto con sus pedidos (JOIN)
-- Une las tablas clientes y pedidos para mostrar quien hizo cada
-- pedido. Imprescindible para el seguimiento de ventas online y
-- para el equipo de atencion al cliente.
-- ---------------------------------------------------------------
SELECT
    c.id_cliente,
    c.nombre,
    c.apellidos,
    c.email,
    p.id_pedido,
    p.fecha_pedido,
    p.estado,
    p.total
FROM clientes c
JOIN pedidos p ON c.id_cliente = p.id_cliente
ORDER BY c.apellidos ASC, p.fecha_pedido DESC;
