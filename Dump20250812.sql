-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: tinta_negra_bd
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `caja`
--

DROP TABLE IF EXISTS `caja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caja` (
  `ID_Caja` int NOT NULL AUTO_INCREMENT,
  `Fecha` date DEFAULT NULL,
  `Monto_apertura` decimal(10,2) DEFAULT NULL,
  `Monto_cierre` decimal(10,2) DEFAULT NULL,
  `Observaciones` text,
  `ID_Empleado` int DEFAULT NULL,
  PRIMARY KEY (`ID_Caja`),
  KEY `ID_Empleado` (`ID_Empleado`),
  CONSTRAINT `caja_ibfk_1` FOREIGN KEY (`ID_Empleado`) REFERENCES `empleados` (`ID_Empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caja`
--

LOCK TABLES `caja` WRITE;
/*!40000 ALTER TABLE `caja` DISABLE KEYS */;
INSERT INTO `caja` VALUES (1,'2025-08-01',10000.00,35000.00,'Día con ventas de agendas',1),(2,'2025-07-23',8000.00,15000.00,'Ventas moderadas',2),(3,'2025-07-29',9000.00,28000.00,'Buen día de ventas',1);
/*!40000 ALTER TABLE `caja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `ID_Cliente` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) DEFAULT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Direccion` varchar(150) DEFAULT NULL,
  PRIMARY KEY (`ID_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Ernesto D Paula','3876190414','ernesto.d.paula@gmail.com','Siria 1265'),(2,'Ines Sanchez','3876190414','serines@hotmail.com','Alvarado 1438'),(3,'Amalia Allendes','3876151179','amalia2001@gmail.com','Alvarado 1483');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras_insumos`
--

DROP TABLE IF EXISTS `compras_insumos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compras_insumos` (
  `ID_Compra` int NOT NULL AUTO_INCREMENT,
  `Fecha` date DEFAULT NULL,
  `Cantidad` int DEFAULT NULL,
  `Costo_total` decimal(10,2) DEFAULT NULL,
  `ID_Insumo` int DEFAULT NULL,
  `ID_Proveedor` int DEFAULT NULL,
  `ID_Movimiento_caja` int DEFAULT NULL,
  PRIMARY KEY (`ID_Compra`),
  KEY `ID_Insumo` (`ID_Insumo`),
  KEY `ID_Proveedor` (`ID_Proveedor`),
  KEY `ID_Movimiento_caja` (`ID_Movimiento_caja`),
  CONSTRAINT `compras_insumos_ibfk_1` FOREIGN KEY (`ID_Insumo`) REFERENCES `insumos` (`ID_Insumo`),
  CONSTRAINT `compras_insumos_ibfk_2` FOREIGN KEY (`ID_Proveedor`) REFERENCES `proveedores` (`ID_Proveedor`),
  CONSTRAINT `compras_insumos_ibfk_3` FOREIGN KEY (`ID_Movimiento_caja`) REFERENCES `movimiento_caja` (`ID_Movimiento_caja`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras_insumos`
--

LOCK TABLES `compras_insumos` WRITE;
/*!40000 ALTER TABLE `compras_insumos` DISABLE KEYS */;
INSERT INTO `compras_insumos` VALUES (1,'2025-08-01',500,4762.00,1,1,4),(2,'2025-08-01',60,23803.00,10,1,4);
/*!40000 ALTER TABLE `compras_insumos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `ID_Empleado` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) DEFAULT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_Empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (1,'Emilia López Paroni','3874111580','tintanegrasalta@gmail.com'),(2,'María Rosario Ibarra','386157160','roibarra9229@gmail.com');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forma_de_pago`
--

DROP TABLE IF EXISTS `forma_de_pago`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forma_de_pago` (
  `ID_forma_de_pago` int NOT NULL AUTO_INCREMENT,
  `Tipo_de_pago` varchar(50) DEFAULT NULL,
  `Descripcion` text,
  PRIMARY KEY (`ID_forma_de_pago`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forma_de_pago`
--

LOCK TABLES `forma_de_pago` WRITE;
/*!40000 ALTER TABLE `forma_de_pago` DISABLE KEYS */;
INSERT INTO `forma_de_pago` VALUES (1,'Efectivo','Pago al contado'),(2,'Transferencia','Pago al CBU tinta.negra.salta'),(3,'Tarjeta de credito','Con interés segun el banco');
/*!40000 ALTER TABLE `forma_de_pago` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insumos`
--

DROP TABLE IF EXISTS `insumos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insumos` (
  `ID_Insumo` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) DEFAULT NULL,
  `Descripcion` text,
  `Stock_actual` int DEFAULT NULL,
  `Stock_Minimo` int DEFAULT NULL,
  PRIMARY KEY (`ID_Insumo`)
) ENGINE=InnoDB AUTO_INCREMENT=109 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insumos`
--

LOCK TABLES `insumos` WRITE;
/*!40000 ALTER TABLE `insumos` DISABLE KEYS */;
INSERT INTO `insumos` VALUES (1,'Papel Obra Blanco','80gr',1500,100),(2,'Papel Obra Nat','80gr',200,50),(3,'Papel fotografico 200gr','resma negra, Artjet',50,10),(4,'Papel fotografico 115gr','Artjet',60,10),(5,'Papel Adhesivo','Artjet',73,10),(6,'Papel Matelina 200gr','bifaz, Artjet',50,10),(7,'Papel Matelina 180gr','Artjet',100,10),(8,'Carton Gris A5','1,5 mm',30,2),(9,'Carton Gris A4','1,5 mm',30,2),(10,'Anillo Alambre Doble 9.5mm','para 5 ojales,  60 hojas',50,4),(11,'Anillo Alambre Doble 16mm','para 5 ojales, 140 hojas',25,4),(12,'Anillo Alambre Doble 22mm','para 5 ojales, 190 hojas',40,4),(13,'Vinilo transparente A5','para plastificar tapas A5',10,4),(14,'Vinilo transparente A4','para plastificar tapas A4',10,4);
/*!40000 ALTER TABLE `insumos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimiento_caja`
--

DROP TABLE IF EXISTS `movimiento_caja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimiento_caja` (
  `ID_Movimiento_caja` int NOT NULL AUTO_INCREMENT,
  `Monto` decimal(10,2) DEFAULT NULL,
  `Tipo` varchar(50) DEFAULT NULL,
  `Descripcion` text,
  `Fecha` date DEFAULT NULL,
  `ID_Caja` int DEFAULT NULL,
  PRIMARY KEY (`ID_Movimiento_caja`),
  KEY `ID_Caja` (`ID_Caja`),
  CONSTRAINT `movimiento_caja_ibfk_1` FOREIGN KEY (`ID_Caja`) REFERENCES `caja` (`ID_Caja`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimiento_caja`
--

LOCK TABLES `movimiento_caja` WRITE;
/*!40000 ALTER TABLE `movimiento_caja` DISABLE KEYS */;
INSERT INTO `movimiento_caja` VALUES (1,24000.00,'Ingreso','Venta de Agenda Semanal 15x15','2025-08-01',1),(2,6000.00,'Ingreso','Venta de Mousepads','2025-07-23',2),(3,10000.00,'Ingreso','Venta de Planchas de Stickers','2025-07-29',3),(4,5000.00,'Egreso','Compra de insumos a Mebac','2025-08-01',1);
/*!40000 ALTER TABLE `movimiento_caja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pagos`
--

DROP TABLE IF EXISTS `pagos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pagos` (
  `ID_Pago` int NOT NULL AUTO_INCREMENT,
  `Fecha` date DEFAULT NULL,
  `Monto` decimal(10,2) DEFAULT NULL,
  `ID_Pedido` int DEFAULT NULL,
  `ID_Movimiento_caja` int DEFAULT NULL,
  `ID_Forma_de_pago` int DEFAULT NULL,
  PRIMARY KEY (`ID_Pago`),
  KEY `ID_Pedido` (`ID_Pedido`),
  KEY `ID_Movimiento_caja` (`ID_Movimiento_caja`),
  KEY `ID_Forma_de_pago` (`ID_Forma_de_pago`),
  CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`ID_Pedido`) REFERENCES `pedidos` (`ID_PEDIDO`),
  CONSTRAINT `pagos_ibfk_2` FOREIGN KEY (`ID_Movimiento_caja`) REFERENCES `movimiento_caja` (`ID_Movimiento_caja`),
  CONSTRAINT `pagos_ibfk_3` FOREIGN KEY (`ID_Forma_de_pago`) REFERENCES `forma_de_pago` (`ID_forma_de_pago`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pagos`
--

LOCK TABLES `pagos` WRITE;
/*!40000 ALTER TABLE `pagos` DISABLE KEYS */;
INSERT INTO `pagos` VALUES (1,'2025-08-01',24000.00,1,1,1),(2,'2025-07-23',6000.00,2,2,2),(3,'2025-07-29',10000.00,3,3,3);
/*!40000 ALTER TABLE `pagos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos` (
  `ID_PEDIDO` int NOT NULL AUTO_INCREMENT,
  `Fecha_pedido` date DEFAULT NULL,
  `Fecha_entrega` date DEFAULT NULL,
  `Estado` varchar(50) DEFAULT NULL,
  `ID_Cliente` int DEFAULT NULL,
  PRIMARY KEY (`ID_PEDIDO`),
  KEY `ID_Cliente` (`ID_Cliente`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`ID_Cliente`) REFERENCES `clientes` (`ID_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos`
--

LOCK TABLES `pedidos` WRITE;
/*!40000 ALTER TABLE `pedidos` DISABLE KEYS */;
INSERT INTO `pedidos` VALUES (1,'2025-08-01','2025-08-07','Entregado',1),(2,'2025-07-23','2025-08-01','Pendiente',2),(3,'2025-07-29','2025-08-07','Entregado',3);
/*!40000 ALTER TABLE `pedidos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidos_x_productos`
--

DROP TABLE IF EXISTS `pedidos_x_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidos_x_productos` (
  `ID_Pedidos_x_Productos` int NOT NULL AUTO_INCREMENT,
  `ID_Pedido` int DEFAULT NULL,
  `ID_Producto` int DEFAULT NULL,
  `Cantidad` int DEFAULT NULL,
  `Subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Pedidos_x_Productos`),
  KEY `ID_Pedido` (`ID_Pedido`),
  KEY `ID_Producto` (`ID_Producto`),
  CONSTRAINT `pedidos_x_productos_ibfk_1` FOREIGN KEY (`ID_Pedido`) REFERENCES `pedidos` (`ID_PEDIDO`),
  CONSTRAINT `pedidos_x_productos_ibfk_2` FOREIGN KEY (`ID_Producto`) REFERENCES `productos` (`ID_Producto`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidos_x_productos`
--

LOCK TABLES `pedidos_x_productos` WRITE;
/*!40000 ALTER TABLE `pedidos_x_productos` DISABLE KEYS */;
INSERT INTO `pedidos_x_productos` VALUES (1,1,3,1,24000.00),(2,2,8,2,6000.00),(3,3,7,5,10000.00);
/*!40000 ALTER TABLE `pedidos_x_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `presupuestos`
--

DROP TABLE IF EXISTS `presupuestos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `presupuestos` (
  `ID_Presupuesto` int NOT NULL AUTO_INCREMENT,
  `Total_Estimado` decimal(10,2) DEFAULT NULL,
  `Aprobado` tinyint(1) DEFAULT NULL,
  `ID_Pedido_x_Producto` int DEFAULT NULL,
  PRIMARY KEY (`ID_Presupuesto`),
  KEY `ID_Pedido_x_Producto` (`ID_Pedido_x_Producto`),
  CONSTRAINT `presupuestos_ibfk_1` FOREIGN KEY (`ID_Pedido_x_Producto`) REFERENCES `pedidos_x_productos` (`ID_Pedidos_x_Productos`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `presupuestos`
--

LOCK TABLES `presupuestos` WRITE;
/*!40000 ALTER TABLE `presupuestos` DISABLE KEYS */;
INSERT INTO `presupuestos` VALUES (1,24000.00,1,1),(2,6000.00,0,2),(3,10000.00,1,3);
/*!40000 ALTER TABLE `presupuestos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `presupuestos_x_insumos`
--

DROP TABLE IF EXISTS `presupuestos_x_insumos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `presupuestos_x_insumos` (
  `ID_Presupuesto` int NOT NULL,
  `ID_Insumo` int NOT NULL,
  `Cantidad` int DEFAULT NULL,
  `Costo_Unitario` decimal(10,2) DEFAULT NULL,
  `Subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Presupuesto`,`ID_Insumo`),
  KEY `ID_Insumo` (`ID_Insumo`),
  CONSTRAINT `presupuestos_x_insumos_ibfk_1` FOREIGN KEY (`ID_Presupuesto`) REFERENCES `presupuestos` (`ID_Presupuesto`),
  CONSTRAINT `presupuestos_x_insumos_ibfk_2` FOREIGN KEY (`ID_Insumo`) REFERENCES `insumos` (`ID_Insumo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `presupuestos_x_insumos`
--

LOCK TABLES `presupuestos_x_insumos` WRITE;
/*!40000 ALTER TABLE `presupuestos_x_insumos` DISABLE KEYS */;
INSERT INTO `presupuestos_x_insumos` VALUES (1,1,40,9.52,380.80),(1,5,2,171.80,343.60),(1,8,2,90.53,181.06),(1,10,2,99.18,198.36),(1,13,2,470.40,94.08),(2,3,1,3000.00,3000.00),(3,5,1,2000.00,2000.00);
/*!40000 ALTER TABLE `presupuestos_x_insumos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `ID_Producto` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) DEFAULT NULL,
  `Descripcion` text,
  `Precio_unitario` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Producto`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'Agenda Semanal Vertical','80 hojas, tapa dura, elastico y marcador',24000.00),(2,'Agenda Semanal Horizontal','80 hojas, tapa dura, elastico y marcador',24000.00),(3,'Agenda Semanal 15x15','80 hojas, tapa dura, elastico y marcador',24000.00),(4,'Agenda Diaria','240 hojas, tapa dura, elastico y marcador',32000.00),(5,'Agenda Dos dias x carilla','150 hojas, tapa dura, elastico y marcador',27000.00),(6,'Stickers por unidad','6 cm, vinilo impreso',1000.00),(7,'Plancha stickers','10x15 cm, vinilo impreso',2000.00),(8,'Mousepad sublimado','imagenes varias',3000.00),(9,'Cuaderno A5','80 hojas rayadas, tapa dura',15000.00);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedores` (
  `ID_Proveedor` int NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) DEFAULT NULL,
  `Telefono` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Rubro` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_Proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (1,'Mebac','3875849278','ventas.salta@mebac.com.ar','Papel, tinta, vinilo'),(2,'INNOA','3875840152','pinsalta@hotmail.com','Impresiones Offset'),(3,'Via Vinilo','3875431268','granformato@viavinilo.com','Impresiones vinilo, corte vinilo');
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-12 17:36:47
