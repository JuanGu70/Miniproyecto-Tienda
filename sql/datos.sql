-- =============================================================
--  NexShop Group S.A. — datos.sql
--  INSERT con datos ficticios pero realistas
-- =============================================================
USE nexshop;

-- ---- SEDES ----
INSERT INTO sedes (nombre, tipo, ciudad, direccion) VALUES
('Almacen Central Valencia',  'almacen_central', 'Valencia',  'Polígono Industrial La Fe, Nave 12, Valencia'),
('Tienda Valencia Centro',    'tienda_fisica',   'Valencia',  'Calle Colón 45, Valencia'),
('Tienda Madrid Gran Via',    'tienda_fisica',   'Madrid',    'Gran Vía 28, Madrid'),
('Tienda Barcelona Diagonal', 'tienda_fisica',   'Barcelona', 'Avinguda Diagonal 100, Barcelona');

-- ---- EMPLEADOS ----
INSERT INTO empleados (nombre, apellidos, dni, email_corporativo, fecha_incorporacion, rol, id_sede) VALUES
('Carlos',   'Ruiz Martínez',    '12345678A', 'c.ruiz@nexshop.es',      '2018-03-01', 'responsable_almacen', 1),
('Marta',    'López García',     '23456789B', 'm.lopez@nexshop.es',     '2019-06-15', 'encargado',           2),
('Jordi',    'Puig Ferrer',      '34567890C', 'j.puig@nexshop.es',      '2020-01-10', 'vendedor',            2),
('Elena',    'Torres Sanz',      '45678901D', 'e.torres@nexshop.es',    '2020-09-01', 'vendedor',            2),
('Roberto',  'Gómez Alonso',     '56789012E', 'r.gomez@nexshop.es',     '2017-11-20', 'encargado',           3),
('Lucía',    'Fernández Díaz',   '67890123F', 'l.fernandez@nexshop.es', '2021-03-05', 'vendedor',            3),
('Pau',      'Vidal Costa',      '78901234G', 'p.vidal@nexshop.es',     '2022-02-14', 'encargado',           4),
('Nuria',    'Mas Soler',        '89012345H', 'n.mas@nexshop.es',       '2022-07-01', 'vendedor',            4),
('Sergio',   'Blanco Ibáñez',    '90123456I', 's.blanco@nexshop.es',    '2015-09-01', 'responsable_IT',      1),
('Ana',      'Ferrer Navarro',   '01234567J', 'a.ferrer@nexshop.es',    '2015-09-01', 'directora_operaciones',1),
('Laura',    'Pons Castelló',    '11223344K', 'l.pons@nexshop.es',      '2016-04-10', 'jefa_atencion_cliente',1),
('David',    'Cano Blasco',      '22334455L', 'd.cano@nexshop.es',      '2016-04-10', 'responsable_logistica',1),
('Irene',    'Castro Molina',    '33445566M', 'i.castro@nexshop.es',    '2021-05-20', 'agente_CAU',           1),
('Pedro',    'Herrero Lozano',   '44556677N', 'p.herrero@nexshop.es',   '2023-01-15', 'agente_CAU',           1),
('Vanesa',   'Mora Segura',      '55667788O', 'v.mora@nexshop.es',      '2019-08-01', 'logistica',            1);

-- ---- CATEGORIAS ----
INSERT INTO categorias (nombre) VALUES
('Informática'),
('Telefonía'),
('Audio y Video'),
('Electrodomésticos'),
('Accesorios');

-- ---- SUBCATEGORIAS ----
INSERT INTO subcategorias (nombre, id_categoria) VALUES
('Portátiles gaming',      1),
('Portátiles oficina',     1),
('Portátiles ultraligeros',1),
('Sobremesas',             1),
('Monitores',              1),
('Smartphones',            2),
('Tablets',                2),
('Auriculares',            3),
('Altavoces',              3),
('Televisores',            3),
('Frigoríficos',           4),
('Lavadoras',              4),
('Fundas y bolsas',        5),
('Teclados y ratones',     5),
('Cargadores',             5);

-- ---- PRODUCTOS ----
INSERT INTO productos (nombre, descripcion, referencia, pvp_actual, id_subcategoria) VALUES
('Laptop Asus ROG Strix G16',        'Portátil gaming i9 32GB RAM 1TB SSD RTX4070',    'NX-L001', 1799.00, 1),
('Laptop Lenovo ThinkPad X1 Carbon', 'Ultraligero empresarial 14" i7 16GB 512GB',       'NX-L002',  999.00, 2),
('Laptop Dell XPS 13',               'Ultraportátil 13" i5 8GB 256GB OLED',             'NX-L003', 1199.00, 3),
('Laptop HP Spectre x360',           'Convertible 14" i7 16GB 1TB',                     'NX-L004', 1399.00, 3),
('Monitor LG UltraWide 34"',         'Curvo 34" WQHD 144Hz USB-C',                      'NX-M001',  699.00, 5),
('Monitor Samsung 27" 4K',           'IPS 4K 60Hz sin marco',                           'NX-M002',  429.00, 5),
('iPhone 15 Pro 256GB',              'Apple A17 Pro, titanio, 48MP',                    'NX-T001', 1199.00, 6),
('Samsung Galaxy S24 Ultra',         'Snapdragon 8 Gen3, S Pen, 200MP',                 'NX-T002', 1299.00, 6),
('iPad Air M2',                      'Pantalla Liquid Retina 11" 128GB WiFi',            'NX-TA01',  749.00, 7),
('Sony WH-1000XM5',                  'Auriculares ANC inalámbrico 30h batería',          'NX-A001',  349.00, 8),
('JBL Charge 5',                     'Altavoz portátil Bluetooth IP67 20h',              'NX-A002',  169.00, 9),
('LG OLED 55" 4K',                   'OLED evo 120Hz Dolby Vision Atmos',               'NX-TV01', 1099.00,10),
('Teclado Logitech MX Keys',         'Inalámbrico retroiluminado multi-dispositivo',     'NX-AC01',   99.00,14),
('Ratón Logitech MX Master 3S',      'Ergonómico 8000DPI silencioso',                   'NX-AC02',   99.00,14),
('Cargador Anker 65W GaN',           'USB-C PD 65W compacto',                           'NX-CA01',   45.00,15);

-- ---- HISTORIAL PVP ----
INSERT INTO historial_pvp (id_producto, pvp, fecha_inicio, fecha_fin) VALUES
(1, 1999.00, '2023-01-01', '2023-10-31'),
(1, 1849.00, '2023-11-01', '2024-05-31'),
(1, 1799.00, '2024-06-01', NULL),
(7, 1299.00, '2023-09-01', '2024-03-31'),
(7, 1199.00, '2024-04-01', NULL),
(10, 399.00, '2023-01-01', '2023-11-30'),
(10, 349.00, '2023-12-01', NULL);

-- ---- PROMOCIONES ----
INSERT INTO promociones (nombre, descripcion, descuento_pct, fecha_inicio, fecha_fin) VALUES
('Black Friday 2023',      'Descuentos especiales BF',           15.00, '2023-11-24', '2023-11-26'),
('Navidad 2023',           'Campaña navideña',                   10.00, '2023-12-15', '2023-12-31'),
('Vuelta al Cole 2024',    'Portátiles y tablets en oferta',      8.00, '2024-09-01', '2024-09-15'),
('Cyber Monday 2024',      'Tecnología a precio reducido',       20.00, '2024-12-02', '2024-12-02'),
('Liquidación Verano',     'Fin de temporada',                   12.00, '2024-07-15', '2024-07-31');

INSERT INTO producto_promocion (id_producto, id_promocion) VALUES
(1, 1),(2, 1),(3, 1),(10, 1),
(1, 2),(7, 2),(12, 2),
(2, 3),(3, 3),(9, 3),
(1, 4),(7, 4),(8, 4),(12, 4),
(5, 5),(6, 5),(13, 5);

-- ---- PROVEEDORES ----
INSERT INTO proveedores (nombre, cif, email, telefono, id_representante) VALUES
('TechDistrib Iberia S.L.',   'B12345678', 'ventas@techdistrib.es',   '912345678', 15),
('Samsung Electronics Spain', 'A87654321', 'b2b@samsung.es',          '934567890', 15),
('Apple Premium Reseller',    'B11223344', 'reseller@apple-spain.es', '915678901', 15),
('LogiMaster Distribución',   'B99887766', 'pedidos@logimaster.es',   '963456789', 15),
('Importek Global S.L.',      'B44332211', 'importek@mail.es',        '918765432', 15);

-- ---- CONDICIONES PRODUCTO-PROVEEDOR ----
INSERT INTO producto_proveedor (id_producto, id_proveedor, precio_coste, plazo_entrega_dias, fecha_inicio, fecha_fin) VALUES
(1,  1, 1350.00, 5,  '2023-01-01', '2023-12-31'),
(1,  1, 1280.00, 4,  '2024-01-01', NULL),
(2,  1,  720.00, 5,  '2023-01-01', NULL),
(3,  1,  890.00, 7,  '2023-01-01', NULL),
(7,  3,  820.00, 3,  '2023-09-01', NULL),
(8,  2,  880.00, 4,  '2023-01-01', NULL),
(9,  3,  520.00, 3,  '2023-01-01', NULL),
(10, 1,  230.00, 6,  '2023-01-01', NULL),
(13, 4,   55.00, 7,  '2023-01-01', NULL),
(14, 4,   55.00, 7,  '2023-01-01', NULL),
(15, 5,   22.00, 10, '2023-01-01', NULL);

-- ---- STOCK ----
INSERT INTO stock (id_producto, id_sede, cantidad) VALUES
-- Almacen central
(1,1,50),(2,1,40),(3,1,35),(4,1,25),(5,1,30),(6,1,45),
(7,1,60),(8,1,55),(9,1,40),(10,1,80),(11,1,70),(12,1,20),
(13,1,100),(14,1,100),(15,1,150),
-- Valencia
(1,2,10),(2,2,8),(7,2,15),(10,2,20),(13,2,25),(14,2,25),
-- Madrid
(1,3,8),(3,3,5),(7,3,12),(8,3,10),(12,3,6),(15,3,30),
-- Barcelona
(2,4,7),(4,4,4),(7,4,10),(9,4,8),(11,4,15),(13,4,20);

-- ---- CLIENTES ----
INSERT INTO clientes (nombre, apellidos, email, password_hash, fecha_nacimiento) VALUES
('Alejandro', 'García Pérez',    'alex.garcia@gmail.com',     SHA2('pass1234',256), '1990-05-15'),
('Beatriz',   'Martínez Ruiz',   'bea.martinez@hotmail.com',  SHA2('bea2024',256),  '1985-11-22'),
('Carlos',    'Sánchez López',   'csanchez@yahoo.es',         SHA2('carlos99',256), '1992-03-08'),
('Diana',     'Fernández Mora',  'diana.fm@gmail.com',        SHA2('diana123',256), '1988-07-30'),
('Emilio',    'Torres Blanco',   'emilio.t@outlook.com',      SHA2('emilio!1',256), '1995-01-12'),
('Fátima',    'Navarro Gil',     'fatima.nav@gmail.com',      SHA2('fat2023',256),  '2000-08-19'),
('Gonzalo',   'Romero Díaz',     'gonzalo.r@gmail.com',       SHA2('gonza88',256),  '1988-04-25'),
('Helena',    'Vidal Comas',     'hvidal@empresa.com',        SHA2('hel1234',256),  '1993-12-03'),
('Ignacio',   'Molina Serrano',  'ignacio.ms@gmail.com',      SHA2('nacho77',256),  NULL),
('Julia',     'Castro Lozano',   'julia.castro@gmail.com',    SHA2('julia23',256),  '1997-06-14');

-- ---- DIRECCIONES DE CLIENTE ----
INSERT INTO direcciones_cliente (id_cliente, tipo, calle, numero, piso, codigo_postal, ciudad, pais) VALUES
(1, 'domicilio', 'Calle Mayor',          '12', '3ºA', '28001', 'Madrid',    'España'),
(1, 'trabajo',   'Paseo de la Castellana','100','5ºB', '28046', 'Madrid',    'España'),
(2, 'domicilio', 'Avenida Diagonal',      '55', '1ºC', '08029', 'Barcelona', 'España'),
(3, 'domicilio', 'Calle Colón',           '8',  NULL,  '46004', 'Valencia',  'España'),
(4, 'domicilio', 'Gran Vía',              '33', '7ºD', '28013', 'Madrid',    'España'),
(5, 'domicilio', 'Calle Alcalá',          '200','2ºA', '28028', 'Madrid',    'España'),
(6, 'domicilio', 'Rambla Catalunya',      '45', NULL,  '08007', 'Barcelona', 'España'),
(7, 'domicilio', 'Calle Sierpes',         '11', '4ºB', '41004', 'Sevilla',   'España'),
(8, 'domicilio', 'Avenida del Puerto',    '22', NULL,  '46023', 'Valencia',  'España'),
(9, 'domicilio', 'Calle Larios',          '7',  '1ºA', '29005', 'Málaga',    'España'),
(10,'domicilio', 'Paseo de Gracia',       '90', '3ºC', '08008', 'Barcelona', 'España');

-- ---- PEDIDOS ONLINE ----
INSERT INTO pedidos (id_cliente, id_direccion, fecha_pedido, estado, total, puntos_canjeados) VALUES
(1, 1, '2024-01-15 10:30:00', 'entregado',   1799.00,    0),
(2, 3, '2024-02-08 16:45:00', 'entregado',   1548.00,    0),
(3, 4, '2024-03-20 11:00:00', 'entregado',    349.00,  200),
(4, 5, '2024-04-05 09:15:00', 'entregado',    699.00,    0),
(5, 6, '2024-05-12 14:30:00', 'cancelado',   1199.00,    0),
(6, 7, '2024-06-01 18:00:00', 'enviado',      198.00,    0),
(7, 8, '2024-07-22 12:10:00', 'entregado',    429.00,  500),
(8, 9, '2024-08-14 09:45:00', 'entregado',   1099.00,    0),
(1, 2, '2024-09-03 16:00:00', 'entregado',    748.00,    0),
(10,11,'2024-10-18 11:30:00', 'pendiente',    144.00,    0);

-- ---- LINEAS DE PEDIDO ----
INSERT INTO lineas_pedido (id_pedido, id_producto, cantidad, pvp_unitario, descuento_pct) VALUES
(1, 1,  1, 1799.00, 0.00),
(2, 7,  1, 1199.00, 0.00),
(2, 10, 1,  349.00, 0.00),
(3, 10, 1,  349.00, 0.00),
(4, 5,  1,  699.00, 0.00),
(5, 7,  1, 1199.00, 0.00),
(6, 13, 1,   99.00, 0.00),
(6, 14, 1,   99.00, 0.00),
(7, 6,  1,  429.00, 0.00),
(8, 12, 1, 1099.00, 0.00),
(9, 9,  1,  749.00, 0.00),
(10,13, 1,   99.00, 0.00),
(10,15, 1,   45.00, 0.00);

-- ---- ENVIOS ----
INSERT INTO envios (id_pedido, id_sede_almacen, numero_seguimiento, transportista, fecha_estimada, fecha_entrega_real, estado) VALUES
(1, 1, 'TRK-2024-001', 'SEUR',     '2024-01-18', '2024-01-17', 'entregado'),
(2, 1, 'TRK-2024-002', 'MRW',      '2024-02-12', '2024-02-11', 'entregado'),
(3, 1, 'TRK-2024-003', 'Correos',  '2024-03-24', '2024-03-23', 'entregado'),
(4, 1, 'TRK-2024-004', 'SEUR',     '2024-04-09', '2024-04-10', 'entregado'),
(6, 1, 'TRK-2024-005', 'GLS',      '2024-06-05', NULL,         'en_transito'),
(7, 1, 'TRK-2024-006', 'MRW',      '2024-07-26', '2024-07-25', 'entregado'),
(8, 1, 'TRK-2024-007', 'SEUR',     '2024-08-18', '2024-08-19', 'entregado'),
(9, 1, 'TRK-2024-008', 'DHL',      '2024-09-07', '2024-09-06', 'entregado'),
(10,1, 'TRK-2024-009', 'Correos',  '2024-10-22', NULL,         'preparando');

INSERT INTO lineas_envio (id_envio, id_linea_pedido, cantidad_enviada) VALUES
(1,1,1),(2,2,1),(2,3,1),(3,4,1),(4,5,1),
(5,7,1),(5,8,1),(6,9,1),(7,10,1),(8,11,1),(9,12,1),(9,13,1);

-- ---- VENTAS PRESENCIALES ----
INSERT INTO ventas_presenciales (id_sede, id_cliente, id_empleado, fecha_venta, total) VALUES
(2, NULL, 3, '2024-01-10 11:30:00',  99.00),
(2, 3,    3, '2024-02-20 17:00:00', 169.00),
(3, NULL, 6, '2024-03-15 12:45:00', 349.00),
(3, 1,    6, '2024-04-22 10:00:00', 198.00),
(4, 7,    8, '2024-05-05 16:30:00',  99.00),
(2, NULL, 4, '2024-06-18 13:00:00',1199.00),
(4, 10,   8, '2024-07-30 11:15:00', 429.00);

INSERT INTO lineas_venta_presencial (id_venta, id_producto, cantidad, pvp_unitario, descuento_pct) VALUES
(1, 13, 1,  99.00, 0.00),
(2, 11, 1, 169.00, 0.00),
(3, 10, 1, 349.00, 0.00),
(4, 13, 1,  99.00, 0.00),
(4, 14, 1,  99.00, 0.00),
(5, 13, 1,  99.00, 0.00),
(6,  7, 1,1199.00, 0.00),
(7,  6, 1, 429.00, 0.00);

-- ---- DEVOLUCIONES PRESENCIALES ----
INSERT INTO devoluciones_presenciales (id_venta, id_empleado, motivo) VALUES
(1, 3, 'Teclado defectuoso, tecla rota al sacarlo de la caja.');

INSERT INTO lineas_devolucion_presencial (id_devolucion, id_producto, cantidad) VALUES
(1, 13, 1);

-- ---- TICKETS DE ATENCION AL CLIENTE ----
INSERT INTO tickets_atencion (id_cliente, id_pedido, id_agente, asunto, descripcion, estado, fecha_apertura, fecha_cierre, nota_resolucion) VALUES
(1, 1,    13, 'Retraso en entrega', 'El pedido debía llegar el día 18 y aún no ha llegado.', 'resuelto', '2024-01-18 10:00:00', '2024-01-19 09:00:00', 'El paquete llegó al día siguiente por incidencia de la agencia.'),
(2, 2,    14, 'Producto incorrecto', 'He recibido un auricular diferente al pedido.', 'resuelto', '2024-02-12 11:30:00', '2024-02-15 16:00:00', 'Se envió el producto correcto y se recogió el incorrecto.'),
(3, NULL, 13, 'Consulta general sobre garantías', 'Quiero saber cuánto tiempo de garantía tienen los portátiles.', 'resuelto', '2024-03-01 09:00:00', '2024-03-01 09:30:00', 'Se informó al cliente: 2 años de garantía legal.'),
(5, 5,    14, 'Pedido cancelado sin previo aviso', 'Me han cancelado el pedido y no sé por qué.', 'en_gestion', '2024-05-13 10:00:00', NULL, NULL),
(NULL,NULL,13, 'Consulta horario tienda Madrid', 'Quiero saber el horario de la tienda de Gran Vía.', 'resuelto', '2024-04-10 12:00:00', '2024-04-10 12:15:00', 'Horario L-S 10:00-21:00 informado.');

-- ---- VALORACIONES ----
INSERT INTO valoraciones (id_cliente, id_producto, puntuacion, comentario, verificada) VALUES
(1,  1, 5, 'Increíble portátil, la pantalla es espectacular y el rendimiento en juegos es bestial.', 1),
(2,  7, 4, 'Muy buen teléfono aunque algo caro. La cámara es brutalmente buena.', 1),
(2, 10, 5, 'Los mejores auriculares que he tenido. La cancelación de ruido es excepcional.', 1),
(3, 10, 4, 'Muy buenos auriculares, el sonido es de alta calidad. Se me hicieron un poco incómodos tras varias horas.', 1),
(4,  5, 5, 'Monitor increíble para trabajar. Recomendadísimo para diseñadores.', 1),
(7,  6, 4, 'La imagen es muy buena pero el menú de configuración es algo confuso.', 1),
(8, 12, 5, 'El televisor es impresionante. El negro del OLED ya no tiene comparación.', 1),
(1,  9, 3, 'Buena tablet pero el almacenamiento base de 128GB se queda corto.', 0),  -- no verificada (histórico)
(9, 13, 4, 'Teclado muy cómodo para trabajar todo el día.', 0);

-- ---- MOVIMIENTOS DE PUNTOS ----
INSERT INTO movimientos_puntos (id_cliente, id_pedido, tipo, puntos, fecha, concepto) VALUES
(1, 1,    'ganado',   17990, '2024-01-17', 'Pedido #1 — 1799.00€ x 10 pts/€'),
(2, 2,    'ganado',   15480, '2024-02-11', 'Pedido #2 — 1548.00€ x 10 pts/€'),
(3, 3,    'canjeado',   200, '2024-03-20', 'Canje descuento pedido #3'),
(3, 3,    'ganado',    3490, '2024-03-23', 'Pedido #3 — 349.00€ x 10 pts/€'),
(4, 4,    'ganado',    6990, '2024-04-10', 'Pedido #4 — 699.00€ x 10 pts/€'),
(6, 6,    'ganado',    1980, '2024-06-05', 'Pedido #6 — 198.00€ x 10 pts/€'),
(7, 7,    'canjeado',   500, '2024-07-22', 'Canje descuento pedido #7'),
(7, 7,    'ganado',    4290, '2024-07-25', 'Pedido #7 — 429.00€ x 10 pts/€'),
(8, 8,    'ganado',   10990, '2024-08-19', 'Pedido #8 — 1099.00€ x 10 pts/€'),
(1, 9,    'ganado',    7480, '2024-09-06', 'Pedido #9 — 748.00€ x 10 pts/€'),
(10,10,   'ganado',    1440, '2024-10-18', 'Pedido #10 — 144.00€ x 10 pts/€');

-- ---- TRANSFERENCIAS DE STOCK ----
INSERT INTO transferencias_stock (id_producto, id_sede_origen, id_sede_destino, cantidad, fecha, id_empleado_autor) VALUES
(1,  1, 2, 5, '2024-01-05', 12),
(7,  1, 3, 8, '2024-02-10', 12),
(10, 1, 2, 15,'2024-03-01', 12),
(13, 1, 4, 10,'2024-04-15', 12),
(3,  1, 3, 4, '2024-05-20', 15);
