-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: shopduck
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `admins` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'admin','123456','Quß║ún trß╗ï vi├¬n ShopDuck','admin@shopduck.com','active','2026-08-23 04:41:45');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'DM001','├üo nam','C├íc sß║ún phß║⌐m ├ío d├ánh cho nam','active','2026-08-23 04:36:22'),(2,'DM002','Quß║ºn nam','C├íc sß║ún phß║⌐m quß║ºn d├ánh cho nam','active','2026-08-23 04:36:22'),(3,'DM003','├üo nß╗»','C├íc sß║ún phß║⌐m ├ío d├ánh cho nß╗»','active','2026-08-23 04:36:22'),(4,'DM004','Phß╗Ñ kiß╗çn','Phß╗Ñ kiß╗çn thß╗¥i trang','inactive','2026-08-23 04:36:22'),(6,'DM005','Gi├áy ','','inactive','2026-08-25 11:03:00'),(7,'DM006','D├⌐p','D├⌐p d├ánh cho c├íc b├⌐\r\n','active','2026-08-25 11:08:12');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `address` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Nguyß╗àn V─ân A','user1','nguyenvana@gmail.com','0901234567','12345678','H├á Nß╗Öi','active','2026-08-23 04:38:41'),(2,'Trß║ºn Thß╗ï B','user2','tranthib@gmail.com','0912345678','123456','TP Hß╗ô Ch├¡ Minh','active','2026-08-23 04:38:41'),(3,'L├¬ V─ân C','user3','levanc@gmail.com','0987654321','123456','─É├á Nß║╡ng','active','2026-08-23 04:38:41'),(4,'L├¬ V─ân D','user4','levand@gmail.com','0987654321','12345678','─É├á Nß║╡ng','active','2026-08-23 04:38:41'),(5,'L├¬ V─ân H','user5','levanh@gmail.com','0987654321','12345678','─É├á Nß║╡ng','active','2026-08-23 04:38:41'),(6,'L├¬ V─ân G','user6','levanG@gmail.com','0987654321','12345678','─É├á Nß║╡ng','locked','2026-08-23 04:38:41'),(7,'L├¬ V─ân F','user7','levanF@gmail.com','0987654321','12345678','─É├á Nß║╡ng','locked','2026-08-23 04:38:41'),(16,'L├¬ V─ân A','levanA','levanA@gmail.com','0987654321','12345678','─É├á Nß║╡ng','active','2026-09-10 06:27:34'),(17,'─É├áo Huy Ho├áng','Hoang','daohuyhoang@gmail.com','0323232323','12345678','','active','2026-09-10 06:47:06'),(18,'Trß║ºn Thß╗ï Test','tranthitest','tranthitest@gmail.com','0912345678','123456','123 ─É╞░ß╗¥ng Cß║ºu Giß║Ñy, Cß║ºu Giß║Ñy, H├á Nß╗Öi','active','2026-09-11 10:13:06');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `order_details` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `price` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details`
--

LOCK TABLES `order_details` WRITE;
/*!40000 ALTER TABLE `order_details` DISABLE KEYS */;
INSERT INTO `order_details` VALUES (1,1,1,1,199000.00,199000.00),(2,1,3,1,350000.00,350000.00),(3,2,2,2,350000.00,700000.00),(4,2,5,1,100000.00,100000.00),(5,3,4,1,220000.00,220000.00),(6,3,1,1,200000.00,200000.00),(7,4,3,2,200000.00,400000.00),(8,6,6,2,200000.00,400000.00),(9,4,4,1,220000.00,220000.00),(10,7,1,2,200000.00,400000.00),(11,7,3,1,400000.00,400000.00),(20,15,1,2,199000.00,398000.00),(21,15,4,1,220000.00,220000.00);
/*!40000 ALTER TABLE `order_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `total_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `payment_method` varchar(50) DEFAULT NULL,
  `shipping_address` varchar(500) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `customer_id` (`customer_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'DH001',1,549000.00,'completed','COD','H├á Nß╗Öi','2026-08-23 04:39:53'),(2,'DH002',2,800000.00,'shipping','COD','TP Hß╗ô Ch├¡ Minh','2026-08-23 04:39:53'),(3,'DH003',3,420000.00,'pending','COD','─É├á Nß║╡ng','2026-08-23 04:39:53'),(4,'DH004',4,420000.00,'pending','COD','─É├á Nß║╡ng','2026-08-23 04:39:53'),(5,'DH005',5,420000.00,'pending','COD','─É├á Nß║╡ng','2026-08-23 04:39:53'),(6,'DH006',6,800000.00,'shipping','COD','TP Hß╗ô Ch├¡ Minh','2026-08-23 04:39:53'),(7,'DH007',7,800000.00,'completed','COD','TP Hß╗ô Ch├¡ Minh','2026-08-23 04:39:53'),(15,'DH553167',18,618000.00,'pending','COD','123 ─É╞░ß╗¥ng Cß║ºu Giß║Ñy, Cß║ºu Giß║Ñy, H├á Nß╗Öi','2026-09-11 10:13:06');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'SP001','├üo',1,199000.00,48,'1789025698548_9adf00db.png','├üo thun nam phong c├ích Basic','active','2026-08-23 04:37:32'),(2,'SP002','├üo',1,350000.00,30,'1789025689375_b00d1c09.png','├üo s╞í mi nam lß╗ïch l├úm','inactive','2026-08-23 04:37:32'),(3,'SP003','Quß║ºn ',2,450000.00,25,'1789025680777_84b4c46b.png','Quß║ºn jean nam thß╗¥i trang','inactive','2026-08-23 04:37:32'),(4,'SP004','├üo thun nß╗»',3,220000.00,44,'1789025673101_c9da5536.png','├üo thun nß╗» trß║╗ trung','active','2026-08-23 04:37:32'),(5,'SP005','D├⌐p',7,650000.00,15,'1789025664855_bb4186e0.png','Gi├áy sneaker thß╗¥i trang','low_stock','2026-08-23 04:37:32'),(6,'SP006','Gi├áy',4,100000.00,10,'1789025657595_8e71252e.png','','active','2026-08-25 11:03:38'),(18,'SP007','├üo d├ái',1,199000.00,50,'1789025617200_673b4881.png','','active','2026-09-10 07:28:26');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-09-11 17:49:04
