-- ============================================
-- INSERCIÓN DE DATOS - TECHZONE
-- ============================================

USE techzone_inventory;

-- ============================================
-- INSERCIÓN: categorias (8 registros)
-- ============================================
INSERT INTO categorias (nombre_categoria, descripcion) VALUES
('Laptops', 'Computadoras portátiles de diferentes marcas y especificaciones'),
('Teléfonos', 'Smartphones y teléfonos móviles'),
('Accesorios', 'Accesorios para dispositivos electrónicos'),
('Componentes', 'Componentes de hardware para PC'),
('Tablets', 'Tabletas electrónicas'),
('Audio', 'Auriculares, parlantes y equipos de audio'),
('Gaming', 'Productos especializados para videojuegos'),
('Periféricos', 'Teclados, mouse, monitores y otros periféricos');

-- ============================================
-- INSERCIÓN: proveedores (7 registros)
-- ============================================
INSERT INTO proveedores (nombre_proveedor, contacto, telefono, email, direccion) VALUES
('Tech Distributors S.A.', 'Carlos Mendoza', '+57-300-1234567', 'ventas@techdist.com', 'Calle 50 #23-45, Bogotá'),
('Global Electronics Ltd.', 'Ana Rodríguez', '+57-310-9876543', 'contacto@globalelec.com', 'Carrera 15 #78-90, Medellín'),
('Digital Supplies Co.', 'Luis Gómez', '+57-320-5551234', 'info@digitalsupplies.com', 'Avenida 80 #12-34, Cali'),
('Smart Tech Partners', 'María López', '+57-315-7778888', 'ventas@smarttechp.com', 'Calle 100 #56-78, Bucaramanga'),
('ProGamer Distribution', 'Jorge Martínez', '+57-305-4443333', 'gaming@progamer.com', 'Carrera 7 #40-50, Bogotá'),
('Mobile World S.A.S.', 'Patricia Silva', '+57-318-2229999', 'info@mobileworld.com', 'Calle 85 #15-20, Medellín'),
('Component Express', 'Ricardo Torres', '+57-312-6665555', 'ventas@componentexp.com', 'Avenida 30 #45-67, Barranquilla');

-- ============================================
-- INSERCIÓN: productos (10 registros por categoría principal)
-- ============================================
INSERT INTO productos (nombre_producto, descripcion, precio, stock, id_categoria, id_proveedor) VALUES
-- LAPTOPS
('Laptop Dell Inspiron 15', 'Intel i5, 8GB RAM, 256GB SSD, 15.6 pulgadas', 2850000.00, 8, 1, 1),
('Laptop HP Pavilion', 'AMD Ryzen 5, 16GB RAM, 512GB SSD', 3200000.00, 6, 1, 2),
('MacBook Air M2', 'Apple M2, 8GB RAM, 256GB SSD', 5500000.00, 3, 1, 1),
('Lenovo ThinkPad E14', 'Intel i7, 16GB RAM, 512GB SSD', 4200000.00, 5, 1, 3),
('ASUS VivoBook 14', 'Intel i3, 8GB RAM, 256GB SSD', 2100000.00, 12, 1, 2),

-- TELÉFONOS
('iPhone 14 Pro', '128GB, 6.1 pulgadas, Cámara triple', 4800000.00, 7, 2, 6),
('Samsung Galaxy S23', '256GB, 6.1 pulgadas, 5G', 3900000.00, 10, 2, 6),
('Xiaomi Redmi Note 12', '128GB, 6.67 pulgadas', 1200000.00, 15, 2, 6),
('Motorola Edge 40', '256GB, 6.55 pulgadas', 2100000.00, 8, 2, 6),
('Google Pixel 7', '128GB, 6.3 pulgadas', 3200000.00, 4, 2, 6),

-- ACCESORIOS
('Cargador USB-C 65W', 'Carga rápida, compatible con múltiples dispositivos', 85000.00, 25, 3, 4),
('Cable HDMI 2.1', '2 metros, soporte 4K a 120Hz', 45000.00, 30, 3, 4),
('Funda Laptop 15.6"', 'Acolchada, resistente al agua', 65000.00, 20, 3, 4),
('Mouse Pad Gaming XXL', '90x40cm, base antideslizante', 55000.00, 18, 3, 5),
('Hub USB-C 7 en 1', 'HDMI, USB 3.0, SD Card Reader', 120000.00, 14, 3, 4),

-- COMPONENTES
('SSD Samsung 1TB NVMe', 'Velocidad lectura 7000MB/s', 450000.00, 10, 4, 7),
('Memoria RAM 16GB DDR4', '3200MHz, Kingston', 280000.00, 12, 4, 7),
('Tarjeta Gráfica RTX 3060', 'NVIDIA, 12GB GDDR6', 2100000.00, 2, 4, 7),
('Procesador AMD Ryzen 7', '5800X, 8 núcleos', 1350000.00, 6, 4, 7),
('Fuente de Poder 750W', 'Certificación 80+ Gold', 380000.00, 8, 4, 7),

-- TABLETS
('iPad Air', '64GB, 10.9 pulgadas, Wi-Fi', 2800000.00, 7, 5, 1),
('Samsung Galaxy Tab S8', '128GB, 11 pulgadas', 2200000.00, 9, 5, 6),
('Lenovo Tab M10', '64GB, 10.1 pulgadas', 850000.00, 11, 5, 3),

-- AUDIO
('Auriculares Sony WH-1000XM5', 'Cancelación de ruido, Bluetooth', 1450000.00, 6, 6, 2),
('Parlante JBL Flip 6', 'Bluetooth, resistente al agua', 520000.00, 14, 6, 2),
('Micrófono Blue Yeti', 'USB, condensador, streaming', 680000.00, 5, 6, 5),

-- GAMING
('Teclado Mecánico Logitech G Pro', 'RGB, switches mecánicos', 580000.00, 9, 7, 5),
('Mouse Gaming Razer DeathAdder', '20000 DPI, RGB', 320000.00, 12, 7, 5),
('Silla Gaming DXRacer', 'Ergonómica, cuero sintético', 1200000.00, 4, 7, 5),

-- PERIFÉRICOS
('Monitor LG 27" 4K', 'IPS, 60Hz, HDR', 1450000.00, 5, 8, 2),
('Webcam Logitech C920', 'Full HD 1080p, micrófono integrado', 380000.00, 10, 8, 2);

-- ============================================
-- INSERCIÓN: clientes (10 registros)
-- ============================================
INSERT INTO clientes (nombre_cliente, email, telefono, direccion) VALUES
('Juan Pérez García', 'juan.perez@email.com', '+57-300-1111111', 'Calle 45 #12-34, Bucaramanga'),
('María Fernanda López', 'mafe.lopez@email.com', '+57-310-2222222', 'Carrera 27 #56-78, Bucaramanga'),
('Carlos Andrés Ruiz', 'carlos.ruiz@email.com', '+57-320-3333333', 'Avenida Quebradaseca #89-12, Floridablanca'),
('Laura Sofía Martínez', 'laura.martinez@email.com', '+57-315-4444444', 'Calle 36 #23-45, Bucaramanga'),
('Andrés Felipe Castro', 'andres.castro@email.com', '+57-305-5555555', 'Carrera 15 #67-89, Piedecuesta'),
('Diana Carolina Rojas', 'diana.rojas@email.com', '+57-318-6666666', 'Calle 52 #34-56, Bucaramanga'),
('Miguel Ángel Torres', 'miguel.torres@email.com', '+57-312-7777777', 'Autopista Floridablanca, Km 2'),
('Valentina Gómez Sánchez', 'valentina.gomez@email.com', '+57-301-8888888', 'Calle 48 #78-90, Bucaramanga'),
('Santiago Ramírez Díaz', 'santiago.ramirez@email.com', '+57-311-9999999', 'Carrera 33 #12-34, Girón'),
('Camila Andrea Vargas', 'camila.vargas@email.com', '+57-319-0000000', 'Calle 60 #45-67, Bucaramanga');

-- ============================================
-- INSERCIÓN: ventas (10 registros)
-- Ventas distribuidas en diferentes fechas
-- ============================================
INSERT INTO ventas (id_cliente, fecha_venta, total, estado) VALUES
(1, '2024-10-01 10:30:00', 2850000.00, 'completada'),
(2, '2024-10-05 14:15:00', 5200000.00, 'completada'),
(3, '2024-09-15 11:20:00', 1050000.00, 'completada'),
(4, '2024-10-10 16:45:00', 7100000.00, 'completada'),
(5, '2024-08-20 09:30:00', 850000.00, 'completada'),
(1, '2024-10-12 13:00:00', 380000.00, 'completada'),
(6, '2024-03-10 15:30:00', 4800000.00, 'completada'),
(7, '2024-10-15 10:00:00', 2780000.00, 'completada'),
(2, '2024-10-18 12:30:00', 1450000.00, 'completada'),
(8, '2024-10-20 17:00:00', 900000.00, 'completada');

-- ============================================
-- INSERCIÓN: detalle_ventas
-- Productos vendidos en cada transacción
-- ============================================
INSERT INTO detalle_ventas (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES
-- Venta 1: Juan compra una laptop
(1, 1, 1, 2850000.00, 2850000.00),

-- Venta 2: María compra laptop y accesorios
(2, 4, 1, 4200000.00, 4200000.00),
(2, 11, 2, 85000.00, 170000.00),
(2, 13, 1, 65000.00, 65000.00),
(2, 12, 1, 45000.00, 45000.00),
(2, 15, 5, 120000.00, 720000.00),

-- Venta 3: Carlos compra accesorios
(3, 11, 3, 85000.00, 255000.00),
(3, 12, 2, 45000.00, 90000.00),
(3, 13, 1, 65000.00, 65000.00),
(3, 14, 2, 55000.00, 110000.00),
(3, 15, 4, 120000.00, 480000.00),

-- Venta 4: Laura compra teléfono y componentes
(4, 6, 1, 4800000.00, 4800000.00),
(4, 16, 1, 450000.00, 450000.00),
(4, 17, 2, 280000.00, 560000.00),
(4, 20, 1, 380000.00, 380000.00),
(4, 25, 1, 520000.00, 520000.00),
(4, 11, 2, 85000.00, 170000.00),
(4, 12, 2, 45000.00, 90000.00),
(4, 13, 1, 65000.00, 65000.00),
(4, 14, 1, 55000.00, 55000.00),

-- Venta 5: Andrés compra tablet (hace 6+ meses)
(5, 23, 1, 850000.00, 850000.00),

-- Venta 6: Juan compra webcam
(6, 32, 1, 380000.00, 380000.00),

-- Venta 7: Diana compra iPhone (hace 6+ meses)
(7, 6, 1, 4800000.00, 4800000.00),

-- Venta 8: Miguel compra componentes
(8, 16, 1, 450000.00, 450000.00),
(8, 17, 2, 280000.00, 560000.00),
(8, 20, 1, 380000.00, 380000.00),
(8, 24, 1, 2200000.00, 2200000.00),
(8, 11, 2, 85000.00, 170000.00),

-- Venta 9: María compra monitor
(9, 31, 1, 1450000.00, 1450000.00),

-- Venta 10: Valentina compra accesorios gaming
(10, 27, 1, 580000.00, 580000.00),
(10, 28, 1, 320000.00, 320000.00);