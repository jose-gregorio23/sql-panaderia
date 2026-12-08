-- ============================================================
-- Datos de ejemplo
-- ============================================================

USE panaderia;

-- Clientes
INSERT INTO clientes (id, nombre, apellido, telefono, distrito) VALUES
    (1, 'Luis', 'Ramirez', '987654321', 'Santa Anita'),
    (2, 'Maria', 'Lopez', '986123456', 'Ate'),
    (3, 'Carlos', 'Torres', '985234567', 'La Molina'),
    (4, 'Ana', 'Flores', '984345678', 'El Agustino'),
    (5, 'Jose', 'Castillo', '983456789', 'San Luis'),
    (6, 'Rosa', 'Vargas', '982567890', 'Santa Anita'),
    (7, 'Pedro', 'Mendoza', '981678901', 'Ate'),
    (8, 'Lucia', 'Rojas', '980789012', 'La Molina'),
    (9, 'Miguel', 'Diaz', '979890123', 'San Borja'),
    (10, 'Carmen', 'Sanchez', '978901234', 'Santa Anita'),
    (11, 'Jorge', 'Perez', '977012345', 'Ate'),
    (12, 'Elena', 'Gutierrez', '976123450', 'San Luis'),
    (13, 'Diego', 'Herrera', '975234561', 'La Molina'),
    (14, 'Sofia', 'Medina', '974345672', 'El Agustino'),
    (15, 'Andres', 'Cruz', '973456783', 'Santa Anita');

-- Productos
INSERT INTO productos (id, nombre, categoria, precio, stock) VALUES
    (1, 'Pan frances', 'Pan', 0.30, 300),
    (2, 'Pan integral', 'Pan', 0.80, 100),
    (3, 'Pan ciabatta', 'Pan', 1.20, 80),
    (4, 'Croissant', 'Bolleria', 2.50, 40),
    (5, 'Empanada de pollo', 'Pasteleria', 3.50, 35),
    (6, 'Empanada de carne', 'Pasteleria', 3.50, 30),
    (7, 'Queque de vainilla', 'Queques', 2.00, 25),
    (8, 'Torta de chocolate', 'Tortas', 45.00, 8),
    (9, 'Torta de tres leches', 'Tortas', 50.00, 6),
    (10, 'Alfajor', 'Dulces', 1.50, 50),
    (11, 'Donut glaseada', 'Dulces', 2.00, 45),
    (12, 'Galleta de avena', 'Galletas', 1.20, 60),
    (13, 'Pionono', 'Pasteleria', 15.00, 10),
    (14, 'Pan de yema', 'Pan', 0.70, 90),
    (15, 'Baguette', 'Pan', 2.50, 25);

-- Proveedores
INSERT INTO proveedores (id, nombre, telefono, producto, ciudad) VALUES
    (1, 'Molinos del Peru', '911111111', 'Harina', 'Lima'),
    (2, 'Distribuidora San Jorge', '922222222', 'Azucar', 'Ate'),
    (3, 'Lacteos Andinos', '933333333', 'Leche', 'Lima'),
    (4, 'Huevos La Granja', '944444444', 'Huevos', 'Lurigancho'),
    (5, 'Mantequillas del Sur', '955555555', 'Mantequilla', 'Lima'),
    (6, 'Dulces y Sabores', '966666666', 'Chocolate', 'Ate'),
    (7, 'Envases Lima', '977777777', 'Bolsas y envases', 'Santa Anita'),
    (8, 'Frutas Selectas', '988888888', 'Frutas', 'La Victoria'),
    (9, 'Levaduras del Peru', '999111111', 'Levadura', 'Lima'),
    (10, 'Esencias Gourmet', '999222222', 'Esencias', 'Ate'),
    (11, 'Cremas del Valle', '999333333', 'Crema de leche', 'Lima'),
    (12, 'Sal Industrial Peru', '999444444', 'Sal', 'Callao'),
    (13, 'Aceites Dorados', '999555555', 'Aceite', 'Ate'),
    (14, 'Nueces y Semillas', '999666666', 'Frutos secos', 'Lima'),
    (15, 'Decoraciones Dulces', '999777777', 'Decoraciones', 'Santa Anita');

-- Ventas
INSERT INTO ventas (id, id_cliente, fecha, metodo_pago, total) VALUES
    (1, 1, '2026-10-01', 'Efectivo', 3.00),
    (2, 2, '2026-10-01', 'Yape', 7.00),
    (3, 3, '2026-10-02', 'Tarjeta', 5.00),
    (4, 4, '2026-10-02', 'Efectivo', 10.50),
    (5, 5, '2026-10-03', 'Yape', 15.00),
    (6, 6, '2026-10-03', 'Efectivo', 4.00),
    (7, 7, '2026-10-04', 'Plin', 6.00),
    (8, 8, '2026-10-04', 'Tarjeta', 45.00),
    (9, 9, '2026-10-05', 'Yape', 8.50),
    (10, 10, '2026-10-05', 'Efectivo', 12.00),
    (11, 11, '2026-10-06', 'Plin', 5.00),
    (12, 12, '2026-10-06', 'Yape', 20.00),
    (13, 13, '2026-10-07', 'Efectivo', 9.00),
    (14, 14, '2026-10-07', 'Tarjeta', 50.00),
    (15, 15, '2026-10-08', 'Yape', 6.00);

-- Detalle de ventas
INSERT INTO detalle_ventas (id, id_venta, id_producto, cantidad, precio_unitario) VALUES
    (1, 1, 1, 10, 0.30),
    (2, 2, 5, 2, 3.50),
    (3, 3, 4, 2, 2.50),
    (4, 4, 5, 3, 3.50),
    (5, 5, 8, 1, 15.00),
    (6, 6, 11, 2, 2.00),
    (7, 7, 2, 5, 0.80),
    (8, 8, 8, 1, 45.00),
    (9, 9, 10, 3, 1.50),
    (10, 10, 13, 1, 12.00),
    (11, 11, 3, 4, 1.25),
    (12, 12, 13, 1, 20.00),
    (13, 13, 14, 10, 0.90),
    (14, 14, 9, 1, 50.00),
    (15, 15, 15, 2, 3.00);
