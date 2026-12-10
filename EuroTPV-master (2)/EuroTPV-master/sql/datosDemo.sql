-- Datos demo
use eurotpv;

-- 1. EMPLEADOS
INSERT INTO empleado (id, nombre, email, usuario, password_hash, rol, usuario_creacion) VALUES
                                                                                            (1, 'Laura Méndez', 'laura.mendez@restaurante.es', 'lmendez', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'ADMIN', 'system'),
                                                                                            (2, 'Carlos Ruiz', 'carlos.ruiz@restaurante.es', 'cruiz', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'CAMARERO', 'lmendez'),
                                                                                            (3, 'Sofía Navarro', 'sofia.navarro@restaurante.es', 'snavarro', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'CAMARERO', 'lmendez');

-- 2. MESAS
INSERT INTO mesa (numero, estado) VALUES
                                      (1, 'LIBRE'),
                                      (2, 'OCUPADA'),
                                      (3, 'LIBRE'),
                                      (4, 'RESERVADA'),
                                      (5, 'LIBRE');

-- 3. PRODUCTOS
-- Nota: IVA 10% habitual en hostelería en España; 21% en bebidas alcohólicas de alta graduación
INSERT INTO producto (id, nombre, categoria, precio, iva_porcentaje, activo, usuario_creacion) VALUES
                                                                                                   (1, 'Caña de cerveza', 'Bebidas', 2.50, 10, TRUE, 'lmendez'),
                                                                                                   (2, 'Refresco de cola', 'Bebidas', 2.80, 10, TRUE, 'lmendez'),
                                                                                                   (3, 'Agua mineral 50cl', 'Bebidas', 2.00, 10, TRUE, 'lmendez'),
                                                                                                   (4, 'Ración de croquetas caseras', 'Entrantes', 9.50, 10, TRUE, 'lmendez'),
                                                                                                   (5, 'Tortilla española (pincho)', 'Entrantes', 3.50, 10, TRUE, 'lmendez'),
                                                                                                   (6, 'Entrecot de ternera a la brasa', 'Principales', 18.50, 10, TRUE, 'lmendez'),
                                                                                                   (7, 'Pulpo á feira', 'Principales', 16.00, 10, TRUE, 'lmendez'),
                                                                                                   (8, 'Tarta de queso al horno', 'Postres', 5.50, 10, TRUE, 'lmendez'),
                                                                                                   (9, 'Café solo', 'Cafés', 1.60, 10, TRUE, 'lmendez'),
                                                                                                   (10, 'Gin Tonic premium', 'Copas', 9.00, 21, TRUE, 'lmendez');

-- 4. VENTAS (Tickets)
-- Venta 1: Mesa 1, ya pagada con tarjeta
-- Venta 2: Pedido en barra (id_mesa = NULL), pagado en efectivo
-- Venta 3: Mesa 2, actualmente abierta (en curso)
INSERT INTO venta (id, fecha_hora, id_empleado, id_mesa, subtotal, iva_porcentaje, total, metodo_pago, estado, usuario_creacion) VALUES
                                                                                                                                     (1, '2026-12-03 14:15:00', 2, 1, 35.00, 10, 38.50, 'TARJETA', 'PAGADA', 'cruiz'),
                                                                                                                                     (2, '2026-12-03 15:05:00', 3, NULL, 6.00, 10, 6.60, 'EFECTIVO', 'PAGADA', 'snavarro'),
                                                                                                                                     (3, '2026-12-03 16:40:00', 2, 2, 23.50, 10, 25.85, 'PENDIENTE', 'ABIERTA', 'cruiz');

-- 5. LÍNEAS DE TICKET
-- Detalle Venta 1 (Subtotal: 2*2.50 + 9.50 + 18.50 + 2.00 = 35.00 €)
INSERT INTO linea_ticket (id_ticket, id_producto, cantidad, precio_ud, iva_porcentaje) VALUES
                                                                                           (1, 1, 2, 2.50, 10),
                                                                                           (1, 4, 1, 9.50, 10),
                                                                                           (1, 6, 1, 18.50, 10),
                                                                                           (1, 3, 1, 2.00, 10);

-- Detalle Venta 2 en barra (Subtotal: 3.50 + 2.50 = 6.00 €)
INSERT INTO linea_ticket (id_ticket, id_producto, cantidad, precio_ud, iva_porcentaje) VALUES
                                                                                           (2, 5, 1, 3.50, 10),
                                                                                           (2, 1, 1, 2.50, 10);

-- Detalle Venta 3 abierta en Mesa 2 (Subtotal: 16.00 + 2*2.80 + 1.90 -> ajustado a 16.00 + 2.00 + 5.50 = 23.50 €)
INSERT INTO linea_ticket (id_ticket, id_producto, cantidad, precio_ud, iva_porcentaje) VALUES
                                                                                           (3, 7, 1, 16.00, 10),
                                                                                           (3, 3, 1, 2.00, 10),
                                                                                           (3, 8, 1, 5.50, 10);