-- RETAILPRO
-- Estructura y datos de prueba

-- =====================================================
-- 1. TABLA: categorias
-- =====================================================
CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL,
    descripcion VARCHAR(200)
);
GO

-- =====================================================
-- 2. TABLA: clientes
-- =====================================================
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    ciudad VARCHAR(50),
    fecha_registro DATE NOT NULL
);
GO

-- =====================================================
-- 3. TABLA: productos
-- =====================================================
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    activo BIT DEFAULT 1,
    CONSTRAINT FK_productos_categorias
        FOREIGN KEY (id_categoria)
        REFERENCES categorias(id_categoria)
);
GO

-- =====================================================
-- 4. TABLA: ventas
-- =====================================================
CREATE TABLE ventas (
    id_venta INT PRIMARY KEY,
    id_cliente INT,
    id_producto INT,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_venta DATE NOT NULL,
    CONSTRAINT FK_ventas_clientes
        FOREIGN KEY (id_cliente)
        REFERENCES clientes(id_cliente),
    CONSTRAINT FK_ventas_productos
        FOREIGN KEY (id_producto)
        REFERENCES productos(id_producto)
);
GO

-- =====================================================
-- 5. DATOS: categorias (4 registros)
-- =====================================================
INSERT INTO categorias (id_categoria, nombre_categoria, descripcion) VALUES
(1, 'Computacion', 'Laptops, PC y monitores'),
(2, 'Accesorios', 'Perifericos y componentes'),
(3, 'Audio', 'Auriculares y parlantes'),
(4, 'Almacenamiento', 'Discos y memorias');
GO

-- =====================================================
-- 6. DATOS: clientes (5 registros)
-- =====================================================
INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
(1, 'Maria Lopez', 'maria@gmail.com', 'Buenos Aires', '2024-01-02'),
(2, 'Carlos Ruiz', 'carlos@gmail.com', 'Cordoba', '2024-02-10'),
(3, 'Ana Gomez', 'ana@gmail.com', 'Rosario', '2024-03-01'),
(4, 'Pedro Sosa', 'pedro@gmail.com', 'Mendoza', '2024-03-15'),
(5, 'Laura Torres', 'laura@gmail.com', 'Tucuman', '2024-03-21');
GO

-- =====================================================
-- 7. DATOS: productos (6 registros)
-- =====================================================
INSERT INTO productos
    (id_producto, nombre_producto, id_categoria, precio, stock, activo)
VALUES
(1, 'Laptop Pro 15', 1, 1200.00, 15, 1),
(2, 'Mouse Inalambrico', 2, 20.00, 60, 1),
(3, 'Monitor 4K 27', 1, 450.00, 12, 1),
(4, 'Auriculares BT Pro', 3, 120.00, 25, 1),
(5, 'SSD Externo 1TB', 4, 130.00, 18, 1),
(6, 'Teclado Mecanico', 2, 95.00, 40, 1);
GO

-- =====================================================
-- 8. DATOS: ventas (10 registros)
-- =====================================================
INSERT INTO ventas
    (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta)
VALUES
(1, 1, 1, 2, 1200.00, '2024-03-05'),
(2, 2, 2, 5, 20.00, '2024-03-06'),
(3, 3, 3, 1, 450.00, '2024-03-07'),
(4, 1, 4, 3, 120.00, '2024-03-08'),
(5, 4, 5, 2, 130.00, '2024-03-10'),
(6, 2, 6, 4, 95.00, '2024-03-11'),
(7, 5, 1, 1, 1200.00, '2024-03-12'),
(8, 3, 2, 8, 20.00, '2024-03-13'),
(9, 4, 4, 1, 120.00, '2024-03-14'),
(10, 5, 3, 2, 450.00, '2024-03-15');
GO