-- Practica de tienda de mercancia
-- PostgreSQL


-- 1. Crear los schemas

CREATE SCHEMA almacen;
CREATE SCHEMA productos;
CREATE SCHEMA proveedores;
CREATE SCHEMA ventas;
CREATE SCHEMA personal;

-- 2. Tablas de almacen

CREATE TABLE almacen.ubicaciones (
    id_ubicacion INT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion VARCHAR(150)
);

CREATE TABLE almacen.movimientos (
    id_movimiento INT PRIMARY KEY,
    tipo_movimiento VARCHAR(50),
    fecha DATE,
    descripcion VARCHAR(150)
);

CREATE TABLE almacen.existencias (
    id_existencia INT PRIMARY KEY,
    id_producto INT,
    cantidad INT,
    stock_minimo INT
);

CREATE TABLE almacen.ajustes (
    id_ajuste INT PRIMARY KEY,
    id_producto INT,
    cantidad INT,
    motivo VARCHAR(150)
);

-- 3. Tablas de productos

CREATE TABLE productos.categorias (
    id_categoria INT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion VARCHAR(150)
);

CREATE TABLE productos.marcas (
    id_marca INT PRIMARY KEY,
    nombre VARCHAR(100),
    pais VARCHAR(80)
);

CREATE TABLE productos.productos (
    id_producto INT PRIMARY KEY,
    nombre VARCHAR(100),
    id_categoria INT REFERENCES productos.categorias(id_categoria),
    id_marca INT REFERENCES productos.marcas(id_marca),
    precio DECIMAL(10,2)
);

CREATE TABLE productos.precios (
    id_precio INT PRIMARY KEY,
    id_producto INT REFERENCES productos.productos(id_producto),
    precio_compra DECIMAL(10,2),
    precio_venta DECIMAL(10,2)
);

-- 4. Tablas de proveedores

CREATE TABLE proveedores.proveedores (
    id_proveedor INT PRIMARY KEY,
    nombre VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(150)
);

CREATE TABLE proveedores.contactos (
    id_contacto INT PRIMARY KEY,
    id_proveedor INT REFERENCES proveedores.proveedores(id_proveedor),
    nombre_contacto VARCHAR(100),
    correo VARCHAR(100)
);

CREATE TABLE proveedores.compras (
    id_compra INT PRIMARY KEY,
    id_proveedor INT REFERENCES proveedores.proveedores(id_proveedor),
    fecha DATE,
    total DECIMAL(10,2)
);

CREATE TABLE proveedores.detalle_compras (
    id_detalle INT PRIMARY KEY,
    id_compra INT REFERENCES proveedores.compras(id_compra),
    id_producto INT,
    cantidad INT,
    precio DECIMAL(10,2)
);

-- 5. Tablas de ventas

CREATE TABLE ventas.clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100),
    telefono VARCHAR(20),
    direccion VARCHAR(150)
);

CREATE TABLE ventas.ventas (
    id_venta INT PRIMARY KEY,
    id_cliente INT REFERENCES ventas.clientes(id_cliente),
    fecha DATE,
    total DECIMAL(10,2)
);

CREATE TABLE ventas.detalle_ventas (
    id_detalle INT PRIMARY KEY,
    id_venta INT REFERENCES ventas.ventas(id_venta),
    id_producto INT,
    cantidad INT,
    precio DECIMAL(10,2)
);

CREATE TABLE ventas.pagos (
    id_pago INT PRIMARY KEY,
    id_venta INT REFERENCES ventas.ventas(id_venta),
    metodo_pago VARCHAR(50),
    monto DECIMAL(10,2),
    fecha DATE
);

-- 6. Tablas de personal

CREATE TABLE personal.puestos (
    id_puesto INT PRIMARY KEY,
    nombre VARCHAR(100),
    descripcion VARCHAR(150)
);

CREATE TABLE personal.empleados (
    id_empleado INT PRIMARY KEY,
    nombre VARCHAR(100),
    id_puesto INT REFERENCES personal.puestos(id_puesto),
    telefono VARCHAR(20),
    salario DECIMAL(10,2)
);

CREATE TABLE personal.usuarios_sistema (
    id_usuario INT PRIMARY KEY,
    nombre_usuario VARCHAR(100),
    correo VARCHAR(100),
    estado VARCHAR(30)
);

CREATE TABLE personal.turnos (
    id_turno INT PRIMARY KEY,
    id_empleado INT REFERENCES personal.empleados(id_empleado),
    horario VARCHAR(100),
    dia VARCHAR(30)
);

-- 7. Insertar registros en almacen

INSERT INTO almacen.ubicaciones VALUES
(1,'Almacen principal','Zona norte'),
(2,'Estante A','Productos de limpieza'),
(3,'Estante B','Ropa y accesorios'),
(4,'Estante C','Electronicos'),
(5,'Bodega secundaria','Mercancia adicional');

INSERT INTO almacen.movimientos VALUES
(1,'Entrada','2026-01-05','Entrada de mercancia'),
(2,'Salida','2026-01-06','Salida por venta'),
(3,'Entrada','2026-01-07','Compra a proveedor'),
(4,'Salida','2026-01-08','Producto defectuoso'),
(5,'Entrada','2026-01-09','Reposicion de productos');

INSERT INTO almacen.existencias VALUES
(1,1,50,10),
(2,2,30,5),
(3,3,40,8),
(4,4,20,5),
(5,5,60,10);

INSERT INTO almacen.ajustes VALUES
(1,1,2,'Ajuste de inventario'),
(2,2,1,'Producto danado'),
(3,3,3,'Correccion de existencia'),
(4,4,2,'Diferencia de inventario'),
(5,5,1,'Revision de almacen');

-- 8. Insertar registros en productos

INSERT INTO productos.categorias VALUES
(1,'Ropa','Prendas de vestir'),
(2,'Limpieza','Articulos de limpieza'),
(3,'Electronicos','Accesorios electronicos'),
(4,'Papeleria','Material escolar'),
(5,'Hogar','Articulos para el hogar');

INSERT INTO productos.marcas VALUES
(1,'Marca Sol','Mexico'),
(2,'Max Clean','Mexico'),
(3,'Tech Plus','China'),
(4,'Escolar','Mexico'),
(5,'Casa Bonita','Mexico');

INSERT INTO productos.productos VALUES
(1,'Playera',1,1,150.00),
(2,'Detergente',2,2,85.00),
(3,'Audifonos',3,3,250.00),
(4,'Cuaderno',4,4,35.00),
(5,'Vaso',5,5,45.00);

INSERT INTO productos.precios VALUES
(1,1,90.00,150.00),
(2,2,50.00,85.00),
(3,3,160.00,250.00),
(4,4,20.00,35.00),
(5,5,25.00,45.00);

-- 9. Insertar registros en proveedores

INSERT INTO proveedores.proveedores VALUES
(1,'Distribuidora del Centro','2291234567','Veracruz'),
(2,'Comercializadora Luna','2292345678','Xalapa'),
(3,'Proveedora Universal','2293456789','Cordoba'),
(4,'Mercancia Express','2294567890','Boca del Rio'),
(5,'Distribuciones Mexico','2295678901','Orizaba');

INSERT INTO proveedores.contactos VALUES
(1,1,'Carlos Perez','carlos@centro.com'),
(2,2,'Maria Lopez','maria@luna.com'),
(3,3,'Jose Ramirez','jose@universal.com'),
(4,4,'Ana Torres','ana@express.com'),
(5,5,'Luis Gomez','luis@distribuciones.com');

INSERT INTO proveedores.compras VALUES
(1,1,'2026-01-10',4500.00),
(2,2,'2026-01-11',3200.00),
(3,3,'2026-01-12',5000.00),
(4,4,'2026-01-13',2800.00),
(5,5,'2026-01-14',3900.00);

INSERT INTO proveedores.detalle_compras VALUES
(1,1,1,20,90.00),
(2,2,2,30,50.00),
(3,3,3,15,160.00),
(4,4,4,40,20.00),
(5,5,5,50,25.00);

-- 10. Insertar registros en ventas

INSERT INTO ventas.clientes VALUES
(1,'Pedro Hernandez','2291111111','Veracruz'),
(2,'Laura Martinez','2292222222','Xalapa'),
(3,'Miguel Sanchez','2293333333','Cordoba'),
(4,'Sofia Ramirez','2294444444','Orizaba'),
(5,'Daniel Cruz','2295555555','Boca del Rio');

INSERT INTO ventas.ventas VALUES
(1,1,'2026-01-15',300.00),
(2,2,'2026-01-16',170.00),
(3,3,'2026-01-17',250.00),
(4,4,'2026-01-18',140.00),
(5,5,'2026-01-19',450.00);

INSERT INTO ventas.detalle_ventas VALUES
(1,1,1,2,150.00),
(2,2,2,2,85.00),
(3,3,3,1,250.00),
(4,4,4,4,35.00),
(5,5,5,10,45.00);

INSERT INTO ventas.pagos VALUES
(1,1,'Efectivo',300.00,'2026-01-15'),
(2,2,'Tarjeta',170.00,'2026-01-16'),
(3,3,'Efectivo',250.00,'2026-01-17'),
(4,4,'Transferencia',140.00,'2026-01-18'),
(5,5,'Tarjeta',450.00,'2026-01-19');

-- 11. Insertar registros en personal

INSERT INTO personal.puestos VALUES
(1,'Administrador','Control general de la tienda'),
(2,'Almacenista','Control de inventario'),
(3,'Vendedor','Atencion a clientes'),
(4,'Comprador','Compras y proveedores'),
(5,'Cajero','Cobro de ventas');

INSERT INTO personal.empleados VALUES
(1,'Roberto Diaz',1,'2291000001',12000.00),
(2,'Andrea Flores',2,'2291000002',9000.00),
(3,'Fernando Ruiz',3,'2291000003',8500.00),
(4,'Gabriela Mora',4,'2291000004',9500.00),
(5,'Ricardo Leon',5,'2291000005',8500.00);

INSERT INTO personal.usuarios_sistema VALUES
(1,'admin_tienda','admin@tienda.com','Activo'),
(2,'almacenista','almacen@tienda.com','Activo'),
(3,'catalogo','catalogo@tienda.com','Activo'),
(4,'compras','compras@tienda.com','Activo'),
(5,'vendedor','ventas@tienda.com','Activo');

INSERT INTO personal.turnos VALUES
(1,1,'08:00 a 16:00','Lunes'),
(2,2,'09:00 a 17:00','Martes'),
(3,3,'10:00 a 18:00','Miercoles'),
(4,4,'08:00 a 16:00','Jueves'),
(5,5,'12:00 a 20:00','Viernes');

-- 12. Crear los usuarios

CREATE USER admin_tienda WITH PASSWORD 'Admin2026!';
CREATE USER almacenista WITH PASSWORD 'Almacen2026!';
CREATE USER catalogo WITH PASSWORD 'Catalogo2026!';
CREATE USER compras WITH PASSWORD 'Compras2026!';
CREATE USER vendedor WITH PASSWORD 'Ventas2026!';

-- 13. Dar permisos en los schemas

-- Administrador
GRANT USAGE, CREATE ON SCHEMA almacen, productos,
proveedores, ventas, personal TO admin_tienda;

-- Almacenista
GRANT USAGE ON SCHEMA almacen, productos TO almacenista;

-- Catalogo
GRANT USAGE ON SCHEMA productos, almacen TO catalogo;

-- Compras y proveedores
GRANT USAGE ON SCHEMA proveedores, productos,
almacen TO compras;

-- Vendedor
GRANT USAGE ON SCHEMA ventas, productos,
personal TO vendedor;

-- 14. Dar permisos en las tablas

-- Administrador: todos los permisos
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA
almacen, productos, proveedores, ventas, personal
TO admin_tienda;

-- Almacenista: consultar, insertar y actualizar
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA almacen
TO almacenista;

GRANT SELECT ON ALL TABLES IN SCHEMA productos
TO almacenista;

-- Catalogo: control de productos
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA productos TO catalogo;

GRANT SELECT ON ALL TABLES IN SCHEMA almacen
TO catalogo;

-- Compras: proveedores y compras
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA proveedores TO compras;

GRANT SELECT ON ALL TABLES IN SCHEMA productos
TO compras;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA almacen
TO compras;

-- Vendedor: control de ventas
GRANT SELECT, INSERT, UPDATE
ON ALL TABLES IN SCHEMA ventas TO vendedor;

GRANT SELECT ON ALL TABLES IN SCHEMA productos
TO vendedor;

GRANT SELECT ON ALL TABLES IN SCHEMA personal
TO vendedor;

-- 15. Permisos para conectarse a la base de datos

GRANT CONNECT ON DATABASE postgres TO
admin_tienda, almacenista, catalogo, compras, vendedor;

-- 16. Comprobar las tablas creadas

SELECT table_schema, table_name
FROM information_schema.tables
WHERE table_schema IN (
    'almacen',
    'productos',
    'proveedores',
    'ventas',
    'personal'
)
ORDER BY table_schema, table_name;

-- 17. Comprobar los registros de las tablas

SELECT 'almacen.ubicaciones' AS tabla, COUNT(*) AS registros FROM almacen.ubicaciones
UNION ALL
SELECT 'almacen.movimientos', COUNT(*) FROM almacen.movimientos
UNION ALL
SELECT 'almacen.existencias', COUNT(*) FROM almacen.existencias
UNION ALL
SELECT 'almacen.ajustes', COUNT(*) FROM almacen.ajustes
UNION ALL
SELECT 'productos.categorias', COUNT(*) FROM productos.categorias
UNION ALL
SELECT 'productos.marcas', COUNT(*) FROM productos.marcas
UNION ALL
SELECT 'productos.productos', COUNT(*) FROM productos.productos
UNION ALL
SELECT 'productos.precios', COUNT(*) FROM productos.precios
UNION ALL
SELECT 'proveedores.proveedores', COUNT(*) FROM proveedores.proveedores
UNION ALL
SELECT 'proveedores.contactos', COUNT(*) FROM proveedores.contactos
UNION ALL
SELECT 'proveedores.compras', COUNT(*) FROM proveedores.compras
UNION ALL
SELECT 'proveedores.detalle_compras', COUNT(*) FROM proveedores.detalle_compras
UNION ALL
SELECT 'ventas.clientes', COUNT(*) FROM ventas.clientes
UNION ALL
SELECT 'ventas.ventas', COUNT(*) FROM ventas.ventas
UNION ALL
SELECT 'ventas.detalle_ventas', COUNT(*) FROM ventas.detalle_ventas
UNION ALL
SELECT 'ventas.pagos', COUNT(*) FROM ventas.pagos
UNION ALL
SELECT 'personal.puestos', COUNT(*) FROM personal.puestos
UNION ALL
SELECT 'personal.empleados', COUNT(*) FROM personal.empleados
UNION ALL
SELECT 'personal.usuarios_sistema', COUNT(*) FROM personal.usuarios_sistema
UNION ALL
SELECT 'personal.turnos', COUNT(*) FROM personal.turnos
ORDER BY tabla;

