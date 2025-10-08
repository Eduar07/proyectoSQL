# 🏪 Sistema de Gestión de Inventario TechZone

## 📋 Descripción

Sistema de base de datos para gestionar el inventario de una tienda de tecnología llamada **TechZone**. Permite registrar productos, clientes, ventas y proveedores.

## 🎯 Funcionalidades

✅ Registrar productos con su stock y precio  
✅ Gestionar información de clientes  
✅ Registrar ventas automáticamente  
✅ Controlar el inventario  
✅ Consultar reportes de ventas  
✅ Identificar productos con bajo stock

---

## 🏗️ Modelo de la Base de Datos

### Tablas Principales:

1. **categorias** - Tipos de productos (Laptops, Teléfonos, etc.)
2. **proveedores** - Empresas que suministran productos
3. **productos** - Catálogo de productos de la tienda
4. **clientes** - Información de compradores
5. **ventas** - Registro de transacciones
6. **detalle_ventas** - Productos vendidos en cada transacción

### Diagrama E-R:

```
CATEGORIAS (1) -----> (N) PRODUCTOS
PROVEEDORES (1) ----> (N) PRODUCTOS
CLIENTES (1) -------> (N) VENTAS
VENTAS (1) ---------> (N) DETALLE_VENTAS
PRODUCTOS (1) ------> (N) DETALLE_VENTAS
```

---

## 🚀 Instalación

### Requisitos:
- MySQL 8.0 o superior
- Cliente MySQL (Workbench, DBeaver, o terminal)

### Pasos:

**1. Conectar a MySQL:**
```bash
mysql -u root -p
```

**2. Ejecutar los archivos en orden:**
```sql
SOURCE db.sql;
SOURCE insert.sql;
SOURCE procedure.sql;
```

---

## 📂 Archivos del Proyecto

| Archivo | Descripción |
|---------|-------------|
| `db.sql` | Crea las tablas de la base de datos |
| `insert.sql` | Inserta datos de ejemplo |
| `queries.sql` | 6 consultas para análisis |
| `procedure.sql` | Procedimiento para registrar ventas |
| `README.md` | Documentación |

---

## 📊 Consultas Disponibles

### 1️⃣ Productos con stock bajo (menos de 5)
```sql
SELECT nombre_producto, stock FROM productos WHERE stock < 5;
```

### 2️⃣ Ventas totales del mes
```sql
SELECT SUM(total) FROM ventas 
WHERE fecha_venta >= '2024-10-01' AND fecha_venta < '2024-11-01';
```

### 3️⃣ Cliente con más compras
```sql
SELECT c.nombre_cliente, COUNT(v.id_venta) AS total_compras
FROM clientes c
INNER JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente
ORDER BY total_compras DESC LIMIT 1;
```

### 4️⃣ Productos más vendidos
```sql
SELECT p.nombre_producto, SUM(dv.cantidad) AS unidades_vendidas
FROM productos p
INNER JOIN detalle_ventas dv ON p.id_producto = dv.id_producto
GROUP BY p.id_producto
ORDER BY unidades_vendidas DESC;
```

### 5️⃣ Ventas en un rango de fechas
```sql
SELECT * FROM ventas
WHERE fecha_venta BETWEEN '2024-10-01' AND '2024-10-15';
```

### 6️⃣ Clientes inactivos (6+ meses sin comprar)
```sql
SELECT c.nombre_cliente, MAX(v.fecha_venta) AS ultima_compra
FROM clientes c
LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
GROUP BY c.id_cliente
HAVING MAX(v.fecha_venta) < DATE_SUB(CURDATE(), INTERVAL 6 MONTH);
```

---

## ⚙️ Procedimiento Almacenado

### Registrar una venta:

```sql
CALL registrar_venta(id_cliente, id_producto, cantidad);
```

**Ejemplo:**
```sql
-- Cliente 1 compra 2 cargadores (producto 11)
CALL registrar_venta(1, 11, 2);
```

### El procedimiento automáticamente:
✅ Verifica que el cliente exista  
✅ Valida que haya stock suficiente  
✅ Calcula el total de la venta  
✅ Actualiza el inventario  
✅ Registra la transacción

---

## 🧪 Ejemplos de Uso

### Ver todos los productos:
```sql
SELECT * FROM productos;
```

### Ver productos de una categoría:
```sql
SELECT p.nombre_producto, p.precio, p.stock
FROM productos p
INNER JOIN categorias c ON p.id_categoria = c.id_categoria
WHERE c.nombre_categoria = 'Laptops';
```

### Ver historial de compras de un cliente:
```sql
SELECT v.fecha_venta, v.total
FROM ventas v
WHERE v.id_cliente = 1
ORDER BY v.fecha_venta DESC;
```

---

## 📞 Soporte

Si tienes dudas, revisa:
- Los comentarios en cada archivo SQL
- La documentación de MySQL: https://dev.mysql.com/doc/

---

## 📄 Licencia

Proyecto educativo - Libre uso

---

⭐ **Desarrollado como ejercicio de bases de datos**