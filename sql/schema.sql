-- =============================================================
--  NexShop Group S.A. — schema.sql
--  Autor: [Tu nombre]
--  Descripcion: Creacion completa de la base de datos relacional
-- =============================================================

DROP DATABASE IF EXISTS nexshop;
CREATE DATABASE nexshop CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE nexshop;

-- -------------------------------------------------------------
-- 1. SEDES (tiendas fisicas + almacen central)
-- -------------------------------------------------------------
CREATE TABLE sedes (
    id_sede       INT AUTO_INCREMENT PRIMARY KEY,
    nombre        VARCHAR(100)  NOT NULL,
    tipo          ENUM('tienda_fisica', 'almacen_central') NOT NULL,
    ciudad        VARCHAR(100)  NOT NULL,
    direccion     VARCHAR(255)  NOT NULL,
    activa        TINYINT(1)    NOT NULL DEFAULT 1
);

-- -------------------------------------------------------------
-- 2. EMPLEADOS
-- Fuente: email de Ana Ferrer — nombre, DNI, email, fecha incorporacion, sede
-- -------------------------------------------------------------
CREATE TABLE empleados (
    id_empleado        INT AUTO_INCREMENT PRIMARY KEY,
    nombre             VARCHAR(100)        NOT NULL,
    apellidos          VARCHAR(150)        NOT NULL,
    dni                CHAR(9)             NOT NULL UNIQUE,
    email_corporativo  VARCHAR(150)        NOT NULL UNIQUE,
    fecha_incorporacion DATE              NOT NULL,
    rol                VARCHAR(100)        NOT NULL,   -- encargado, vendedor, responsable_almacen, agente_CAU, logistica...
    id_sede            INT                 NOT NULL,
    FOREIGN KEY (id_sede) REFERENCES sedes(id_sede)
);

-- -------------------------------------------------------------
-- 3. CATEGORIAS y SUBCATEGORIAS (jerarquia de dos niveles)
-- Fuente: descripcion empresa — "organizados en categorias y subcategorias"
-- -------------------------------------------------------------
CREATE TABLE categorias (
    id_categoria   INT AUTO_INCREMENT PRIMARY KEY,
    nombre         VARCHAR(100) NOT NULL
);

CREATE TABLE subcategorias (
    id_subcategoria  INT AUTO_INCREMENT PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    id_categoria     INT          NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

-- -------------------------------------------------------------
-- 4. PRODUCTOS
-- Un producto pertenece a exactamente UNA subcategoria
-- -------------------------------------------------------------
CREATE TABLE productos (
    id_producto      INT AUTO_INCREMENT PRIMARY KEY,
    nombre           VARCHAR(200)    NOT NULL,
    descripcion      TEXT,
    referencia       VARCHAR(50)     NOT NULL UNIQUE,
    pvp_actual       DECIMAL(10,2)   NOT NULL CHECK (pvp_actual >= 0),
    id_subcategoria  INT             NOT NULL,
    activo           TINYINT(1)      NOT NULL DEFAULT 1,
    FOREIGN KEY (id_subcategoria) REFERENCES subcategorias(id_subcategoria)
);

-- -------------------------------------------------------------
-- 5. HISTORIAL DE PVP
-- Fuente: "precio de venta al publico (PVP) que puede variar con el tiempo"
-- Guarda cada cambio de precio con fecha de inicio; el mas reciente es el vigente
-- -------------------------------------------------------------
CREATE TABLE historial_pvp (
    id_historial_pvp  INT AUTO_INCREMENT PRIMARY KEY,
    id_producto       INT            NOT NULL,
    pvp               DECIMAL(10,2)  NOT NULL CHECK (pvp >= 0),
    fecha_inicio      DATE           NOT NULL,
    fecha_fin         DATE,          -- NULL = vigente actualmente
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- -------------------------------------------------------------
-- 6. PROMOCIONES
-- Fuente: "descuento porcentual sobre el PVP durante un rango de fechas"
-- Un producto puede tener varias promociones historicas
-- -------------------------------------------------------------
CREATE TABLE promociones (
    id_promocion     INT AUTO_INCREMENT PRIMARY KEY,
    nombre           VARCHAR(150)   NOT NULL,
    descripcion      TEXT,
    descuento_pct    DECIMAL(5,2)   NOT NULL CHECK (descuento_pct > 0 AND descuento_pct <= 100),
    fecha_inicio     DATE           NOT NULL,
    fecha_fin        DATE           NOT NULL,
    CHECK (fecha_fin >= fecha_inicio)
);

-- Tabla intermedia N:M producto <-> promocion
CREATE TABLE producto_promocion (
    id_producto    INT NOT NULL,
    id_promocion   INT NOT NULL,
    PRIMARY KEY (id_producto, id_promocion),
    FOREIGN KEY (id_producto)  REFERENCES productos(id_producto),
    FOREIGN KEY (id_promocion) REFERENCES promociones(id_promocion)
);

-- -------------------------------------------------------------
-- 7. PROVEEDORES
-- -------------------------------------------------------------
CREATE TABLE proveedores (
    id_proveedor          INT AUTO_INCREMENT PRIMARY KEY,
    nombre                VARCHAR(200) NOT NULL,
    cif                   VARCHAR(20)  NOT NULL UNIQUE,
    email                 VARCHAR(150),
    telefono              VARCHAR(20),
    id_representante      INT,   -- empleado de NexShop asignado
    FOREIGN KEY (id_representante) REFERENCES empleados(id_empleado)
);

-- -------------------------------------------------------------
-- 8. CONDICIONES PRODUCTO-PROVEEDOR (historico)
-- Fuente: "precio de coste y plazo de entrega en dias... datos cambian periodicamente"
-- Relacion N:M con historial
-- -------------------------------------------------------------
CREATE TABLE producto_proveedor (
    id_producto_proveedor  INT AUTO_INCREMENT PRIMARY KEY,
    id_producto            INT           NOT NULL,
    id_proveedor           INT           NOT NULL,
    precio_coste           DECIMAL(10,2) NOT NULL CHECK (precio_coste >= 0),
    plazo_entrega_dias     INT           NOT NULL CHECK (plazo_entrega_dias >= 0),
    fecha_inicio           DATE          NOT NULL,
    fecha_fin              DATE,          -- NULL = condicion vigente
    FOREIGN KEY (id_producto)  REFERENCES productos(id_producto),
    FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor)
);

-- -------------------------------------------------------------
-- 9. STOCK POR UBICACION
-- Fuente: "cada tienda y el almacen central tienen su propio nivel de stock"
-- -------------------------------------------------------------
CREATE TABLE stock (
    id_stock     INT AUTO_INCREMENT PRIMARY KEY,
    id_producto  INT NOT NULL,
    id_sede      INT NOT NULL,
    cantidad     INT NOT NULL DEFAULT 0 CHECK (cantidad >= 0),
    UNIQUE KEY uq_producto_sede (id_producto, id_sede),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    FOREIGN KEY (id_sede)     REFERENCES sedes(id_sede)
);

-- -------------------------------------------------------------
-- 10. TRANSFERENCIAS DE STOCK
-- Fuente: "transferencias quedan registradas con fecha, origen, destino, producto, cantidad, empleado"
-- -------------------------------------------------------------
CREATE TABLE transferencias_stock (
    id_transferencia   INT AUTO_INCREMENT PRIMARY KEY,
    id_producto        INT  NOT NULL,
    id_sede_origen     INT  NOT NULL,
    id_sede_destino    INT  NOT NULL,
    cantidad           INT  NOT NULL CHECK (cantidad > 0),
    fecha              DATE NOT NULL,
    id_empleado_autor  INT  NOT NULL,
    CHECK (id_sede_origen <> id_sede_destino),
    FOREIGN KEY (id_producto)       REFERENCES productos(id_producto),
    FOREIGN KEY (id_sede_origen)    REFERENCES sedes(id_sede),
    FOREIGN KEY (id_sede_destino)   REFERENCES sedes(id_sede),
    FOREIGN KEY (id_empleado_autor) REFERENCES empleados(id_empleado)
);

-- -------------------------------------------------------------
-- 11. CLIENTES REGISTRADOS (online)
-- Fuente: "nombre, apellidos, email, contrasena, fecha de nacimiento (opcional)"
-- -------------------------------------------------------------
CREATE TABLE clientes (
    id_cliente         INT AUTO_INCREMENT PRIMARY KEY,
    nombre             VARCHAR(100)  NOT NULL,
    apellidos          VARCHAR(150)  NOT NULL,
    email              VARCHAR(150)  NOT NULL UNIQUE,
    password_hash      VARCHAR(255)  NOT NULL,
    fecha_nacimiento   DATE,
    fecha_registro     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    activo             TINYINT(1)    NOT NULL DEFAULT 1
);

-- -------------------------------------------------------------
-- 12. DIRECCIONES DE CLIENTE
-- Fuente: "multiples direcciones... calle, numero, piso, cp, ciudad, pais"
-- -------------------------------------------------------------
CREATE TABLE direcciones_cliente (
    id_direccion   INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente     INT           NOT NULL,
    tipo           VARCHAR(50)   NOT NULL DEFAULT 'otro',   -- domicilio, trabajo, otro
    calle          VARCHAR(255)  NOT NULL,
    numero         VARCHAR(10)   NOT NULL,
    piso           VARCHAR(20),
    codigo_postal  VARCHAR(10)   NOT NULL,
    ciudad         VARCHAR(100)  NOT NULL,
    pais           VARCHAR(100)  NOT NULL DEFAULT 'España',
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- -------------------------------------------------------------
-- 13. PEDIDOS ONLINE
-- Fuente: logistica — "asignado al almacen mas cercano... genera varios envios"
-- Fuente: cliente elige direccion de entrega
-- -------------------------------------------------------------
CREATE TABLE pedidos (
    id_pedido       INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente      INT           NOT NULL,
    id_direccion    INT           NOT NULL,
    fecha_pedido    DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado          ENUM('pendiente','confirmado','enviado','entregado','cancelado') NOT NULL DEFAULT 'pendiente',
    total           DECIMAL(10,2) NOT NULL CHECK (total >= 0),
    puntos_canjeados INT          NOT NULL DEFAULT 0 CHECK (puntos_canjeados >= 0),
    FOREIGN KEY (id_cliente)   REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_direccion) REFERENCES direcciones_cliente(id_direccion)
);

-- -------------------------------------------------------------
-- 14. LINEAS DE PEDIDO ONLINE
-- -------------------------------------------------------------
CREATE TABLE lineas_pedido (
    id_linea_pedido  INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido        INT           NOT NULL,
    id_producto      INT           NOT NULL,
    cantidad         INT           NOT NULL CHECK (cantidad > 0),
    pvp_unitario     DECIMAL(10,2) NOT NULL CHECK (pvp_unitario >= 0),
    descuento_pct    DECIMAL(5,2)  NOT NULL DEFAULT 0.00,
    FOREIGN KEY (id_pedido)   REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- -------------------------------------------------------------
-- 15. ENVIOS (un pedido puede generar varios envios parciales)
-- Fuente: "cada envio tiene su propio numero de seguimiento, transportista y fecha estimada"
-- -------------------------------------------------------------
CREATE TABLE envios (
    id_envio             INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido            INT           NOT NULL,
    id_sede_almacen      INT           NOT NULL,   -- almacen de origen del envio
    numero_seguimiento   VARCHAR(100)  NOT NULL UNIQUE,
    transportista        VARCHAR(100)  NOT NULL,
    fecha_estimada       DATE          NOT NULL,
    fecha_entrega_real   DATE,
    estado               ENUM('preparando','en_transito','entregado','devuelto') NOT NULL DEFAULT 'preparando',
    FOREIGN KEY (id_pedido)       REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_sede_almacen) REFERENCES sedes(id_sede)
);

-- Productos incluidos en cada envio parcial
CREATE TABLE lineas_envio (
    id_linea_envio   INT AUTO_INCREMENT PRIMARY KEY,
    id_envio         INT NOT NULL,
    id_linea_pedido  INT NOT NULL,
    cantidad_enviada INT NOT NULL CHECK (cantidad_enviada > 0),
    FOREIGN KEY (id_envio)        REFERENCES envios(id_envio),
    FOREIGN KEY (id_linea_pedido) REFERENCES lineas_pedido(id_linea_pedido)
);

-- -------------------------------------------------------------
-- 16. VENTAS PRESENCIALES (ticket de tienda fisica)
-- Fuente: "ticket de venta (no un pedido online) con los mismos productos y cantidades"
-- Nota de diseno: tabla separada de pedidos para no mezclar flujos de negocio
-- El campo id_cliente es nullable: cliente puede no estar registrado
-- -------------------------------------------------------------
CREATE TABLE ventas_presenciales (
    id_venta         INT AUTO_INCREMENT PRIMARY KEY,
    id_sede          INT           NOT NULL,
    id_cliente       INT,          -- NULL si cliente no registrado
    id_empleado      INT           NOT NULL,
    fecha_venta      DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total            DECIMAL(10,2) NOT NULL CHECK (total >= 0),
    FOREIGN KEY (id_sede)      REFERENCES sedes(id_sede),
    FOREIGN KEY (id_cliente)   REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_empleado)  REFERENCES empleados(id_empleado)
);

-- -------------------------------------------------------------
-- 17. LINEAS DE VENTA PRESENCIAL
-- -------------------------------------------------------------
CREATE TABLE lineas_venta_presencial (
    id_linea_venta  INT AUTO_INCREMENT PRIMARY KEY,
    id_venta        INT           NOT NULL,
    id_producto     INT           NOT NULL,
    cantidad        INT           NOT NULL CHECK (cantidad > 0),
    pvp_unitario    DECIMAL(10,2) NOT NULL CHECK (pvp_unitario >= 0),
    descuento_pct   DECIMAL(5,2)  NOT NULL DEFAULT 0.00,
    FOREIGN KEY (id_venta)     REFERENCES ventas_presenciales(id_venta),
    FOREIGN KEY (id_producto)  REFERENCES productos(id_producto)
);

-- -------------------------------------------------------------
-- 18. DEVOLUCIONES PRESENCIALES
-- Fuente: "documento de devolucion vinculado al ticket original"
-- -------------------------------------------------------------
CREATE TABLE devoluciones_presenciales (
    id_devolucion   INT AUTO_INCREMENT PRIMARY KEY,
    id_venta        INT           NOT NULL,
    id_empleado     INT           NOT NULL,
    fecha           DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motivo          TEXT,
    FOREIGN KEY (id_venta)     REFERENCES ventas_presenciales(id_venta),
    FOREIGN KEY (id_empleado)  REFERENCES empleados(id_empleado)
);

CREATE TABLE lineas_devolucion_presencial (
    id_linea_devolucion  INT AUTO_INCREMENT PRIMARY KEY,
    id_devolucion        INT NOT NULL,
    id_producto          INT NOT NULL,
    cantidad             INT NOT NULL CHECK (cantidad > 0),
    FOREIGN KEY (id_devolucion) REFERENCES devoluciones_presenciales(id_devolucion),
    FOREIGN KEY (id_producto)   REFERENCES productos(id_producto)
);

-- -------------------------------------------------------------
-- 19. TICKETS DE ATENCION AL CLIENTE
-- Fuente: "asunto, descripcion, fecha apertura, estado, agente, pedido opcional"
-- Las devoluciones online tambien generan un ticket
-- -------------------------------------------------------------
CREATE TABLE tickets_atencion (
    id_ticket        INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente       INT,          -- puede ser NULL (consulta de no registrado)
    id_pedido        INT,          -- NULL si no esta vinculado a pedido
    id_agente        INT           NOT NULL,
    asunto           VARCHAR(255)  NOT NULL,
    descripcion      TEXT          NOT NULL,
    fecha_apertura   DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estado           ENUM('abierto','en_gestion','resuelto') NOT NULL DEFAULT 'abierto',
    fecha_cierre     DATETIME,
    nota_resolucion  TEXT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_pedido)  REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_agente)  REFERENCES empleados(id_empleado)
);

-- -------------------------------------------------------------
-- 20. VALORACIONES DE PRODUCTOS
-- Fuente: email Ana — "puntuar 1 a 5, solo una vez por producto aunque comprado en varios pedidos"
-- "filtrar verificadas vs no verificadas"
-- -------------------------------------------------------------
CREATE TABLE valoraciones (
    id_valoracion   INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente      INT           NOT NULL,
    id_producto     INT           NOT NULL,
    puntuacion      TINYINT       NOT NULL CHECK (puntuacion BETWEEN 1 AND 5),
    comentario      TEXT,
    fecha           DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    verificada      TINYINT(1)    NOT NULL DEFAULT 0,   -- 1 = compra confirmada
    UNIQUE KEY uq_cliente_producto (id_cliente, id_producto),
    FOREIGN KEY (id_cliente)  REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- -------------------------------------------------------------
-- 21. PROGRAMA DE FIDELIZACION — MOVIMIENTOS DE PUNTOS
-- Fuente: email Ana — "guardar cada movimiento: cuando, en que pedido, cuantos, ganados o canjeados"
-- El saldo siempre se calcula desde el historico, NO se guarda campo saldo_actual
-- -------------------------------------------------------------
CREATE TABLE movimientos_puntos (
    id_movimiento   INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente      INT           NOT NULL,
    id_pedido       INT,          -- NULL si es canje manual u otro motivo
    tipo            ENUM('ganado','canjeado') NOT NULL,
    puntos          INT           NOT NULL CHECK (puntos > 0),
    fecha           DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    concepto        VARCHAR(255),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_pedido)  REFERENCES pedidos(id_pedido)
);
