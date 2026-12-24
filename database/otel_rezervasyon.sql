-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: otel_rezervasyon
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
-- Table structure for table `ek_hizmetler`
--

DROP TABLE IF EXISTS `ek_hizmetler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ek_hizmetler` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `birim_fiyat` decimal(38,2) NOT NULL,
  `hizmet_adi` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKpdgkwkvgcya9aksorq83r1ae` (`hizmet_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ek_hizmetler`
--

LOCK TABLES `ek_hizmetler` WRITE;
/*!40000 ALTER TABLE `ek_hizmetler` DISABLE KEYS */;
INSERT INTO `ek_hizmetler` VALUES (1,350.00,'Açık Büfe Kahvaltı'),(2,800.00,'Spa ve Masaj'),(3,600.00,'Havaalanı Transferi');
/*!40000 ALTER TABLE `ek_hizmetler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `islem_loglari`
--

DROP TABLE IF EXISTS `islem_loglari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `islem_loglari` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `aciklama` varchar(255) DEFAULT NULL,
  `islem_tarihi` datetime(6) NOT NULL,
  `islem_tipi` varchar(255) NOT NULL,
  `tablo_adi` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=208 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `islem_loglari`
--

LOCK TABLES `islem_loglari` WRITE;
/*!40000 ALTER TABLE `islem_loglari` DISABLE KEYS */;
INSERT INTO `islem_loglari` VALUES (1,'1 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 20:19:30.000000','INSERT','rezervasyonlar'),(2,'2 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 20:45:34.000000','INSERT','rezervasyonlar'),(3,'3 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 21:40:02.000000','INSERT','rezervasyonlar'),(4,'4 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 22:47:36.000000','INSERT','rezervasyonlar'),(5,'5 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 22:50:17.000000','INSERT','rezervasyonlar'),(6,'6 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 23:32:23.000000','INSERT','rezervasyonlar'),(7,'7 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 23:34:37.000000','INSERT','rezervasyonlar'),(8,'8 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(9,'9 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(10,'10 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(11,'11 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(12,'12 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(13,'13 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(14,'14 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(15,'15 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(16,'16 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(17,'17 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(18,'18 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(19,'19 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(20,'20 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(21,'21 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(22,'22 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(23,'23 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(24,'24 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(25,'25 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(26,'26 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(27,'27 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(28,'28 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(29,'29 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(30,'30 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(31,'31 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(32,'32 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(33,'33 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(34,'34 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(35,'35 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(36,'36 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(37,'37 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(38,'38 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(39,'39 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(40,'40 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(41,'41 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(42,'42 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(43,'43 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(44,'44 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(45,'45 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(46,'46 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(47,'47 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(48,'48 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(49,'49 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(50,'50 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(51,'51 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(52,'52 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(53,'53 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(54,'54 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(55,'55 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(56,'56 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(57,'57 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(58,'58 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(59,'59 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(60,'60 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(61,'61 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(62,'62 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(63,'63 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(64,'64 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(65,'65 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(66,'66 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(67,'67 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(68,'68 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(69,'69 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(70,'70 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(71,'71 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(72,'72 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(73,'73 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(74,'74 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(75,'75 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(76,'76 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(77,'77 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(78,'78 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(79,'79 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(80,'80 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(81,'81 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(82,'82 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(83,'83 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(84,'84 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(85,'85 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(86,'86 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(87,'87 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(88,'88 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(89,'89 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(90,'90 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(91,'91 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(92,'92 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(93,'93 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(94,'94 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(95,'95 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(96,'96 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(97,'97 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(98,'98 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(99,'99 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(100,'100 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(101,'101 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(102,'102 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(103,'103 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(104,'104 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(105,'105 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(106,'106 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(107,'107 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(108,'108 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(109,'109 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(110,'110 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(111,'111 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(112,'112 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(113,'113 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(114,'114 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(115,'115 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(116,'116 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(117,'117 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(118,'118 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:18.000000','INSERT','rezervasyonlar'),(119,'119 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(120,'120 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(121,'121 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(122,'122 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(123,'123 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(124,'124 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(125,'125 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(126,'126 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(127,'127 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(128,'128 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(129,'129 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(130,'130 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(131,'131 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(132,'132 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(133,'133 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(134,'134 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(135,'135 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(136,'136 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(137,'137 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(138,'138 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(139,'139 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(140,'140 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(141,'141 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(142,'142 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(143,'143 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(144,'144 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(145,'145 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(146,'146 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(147,'147 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(148,'148 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(149,'149 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(150,'150 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(151,'151 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(152,'152 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(153,'153 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(154,'154 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(155,'155 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(156,'156 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(157,'157 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(158,'158 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(159,'159 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(160,'160 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(161,'161 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(162,'162 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(163,'163 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(164,'164 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(165,'165 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(166,'166 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(167,'167 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(168,'168 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(169,'169 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(170,'170 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(171,'171 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(172,'172 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(173,'173 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(174,'174 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(175,'175 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(176,'176 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(177,'177 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(178,'178 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(179,'179 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(180,'180 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(181,'181 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(182,'182 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(183,'183 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(184,'184 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(185,'185 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(186,'186 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(187,'187 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(188,'188 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(189,'189 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(190,'190 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(191,'191 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(192,'192 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(193,'193 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(194,'194 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(195,'195 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(196,'196 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(197,'197 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(198,'198 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(199,'199 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(200,'200 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(201,'201 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(202,'202 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(203,'203 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(204,'204 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(205,'205 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(206,'206 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar'),(207,'207 numaralı yeni rezervasyon oluşturuldu.','2026-12-24 19:37:19.000000','INSERT','rezervasyonlar');
/*!40000 ALTER TABLE `islem_loglari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konaklama_hizmetleri`
--

DROP TABLE IF EXISTS `konaklama_hizmetleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konaklama_hizmetleri` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `adet` int NOT NULL,
  `tarih` datetime(6) NOT NULL,
  `ek_hizmet_id` bigint NOT NULL,
  `konaklama_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKafrjkq6vvbt63an2vdcegvg5v` (`ek_hizmet_id`),
  KEY `FK7dyf20b58crwuuynmyn7hr3q3` (`konaklama_id`),
  CONSTRAINT `FK7dyf20b58crwuuynmyn7hr3q3` FOREIGN KEY (`konaklama_id`) REFERENCES `konaklamalar` (`id`),
  CONSTRAINT `FKafrjkq6vvbt63an2vdcegvg5v` FOREIGN KEY (`ek_hizmet_id`) REFERENCES `ek_hizmetler` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konaklama_hizmetleri`
--

LOCK TABLES `konaklama_hizmetleri` WRITE;
/*!40000 ALTER TABLE `konaklama_hizmetleri` DISABLE KEYS */;
/*!40000 ALTER TABLE `konaklama_hizmetleri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konaklamalar`
--

DROP TABLE IF EXISTS `konaklamalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konaklamalar` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `gercek_cikis_zamani` datetime(6) DEFAULT NULL,
  `gercek_giris_zamani` datetime(6) DEFAULT NULL,
  `islem_yapan_personel_id` bigint NOT NULL,
  `rezervasyon_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKk5e3a29isrmq4r8ed21p0sngi` (`rezervasyon_id`),
  KEY `FKa8d0xgxu48pqf2amt0s364h7g` (`islem_yapan_personel_id`),
  CONSTRAINT `FKa8d0xgxu48pqf2amt0s364h7g` FOREIGN KEY (`islem_yapan_personel_id`) REFERENCES `personeller` (`id`),
  CONSTRAINT `FKmef8mldboh3qhdcu2qngcg31k` FOREIGN KEY (`rezervasyon_id`) REFERENCES `rezervasyonlar` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konaklamalar`
--

LOCK TABLES `konaklamalar` WRITE;
/*!40000 ALTER TABLE `konaklamalar` DISABLE KEYS */;
/*!40000 ALTER TABLE `konaklamalar` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_checkin_oda_dolu` AFTER INSERT ON `konaklamalar` FOR EACH ROW BEGIN
    -- Konaklama başladığında, o konaklamaya ait rezervasyonun içindeki odayı bul ve durumunu 'dolu' yap
    UPDATE odalar
    SET durum = 'dolu'
    WHERE id = (SELECT oda_id FROM rezervasyonlar WHERE id = NEW.rezervasyon_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_checkout_oda_temizlikte` AFTER UPDATE ON `konaklamalar` FOR EACH ROW BEGIN
    -- Eğer müşterinin çıkış zamanı girilmişse (yani check-out işlemi yapıldıysa) odayı 'temizlikte' yap
    IF NEW.gercek_cikis_zamani IS NOT NULL AND OLD.gercek_cikis_zamani IS NULL THEN
        UPDATE odalar
        SET durum = 'temizlikte'
        WHERE id = (SELECT oda_id FROM rezervasyonlar WHERE id = NEW.rezervasyon_id);
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `kullanicilar`
--

DROP TABLE IF EXISTS `kullanicilar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kullanicilar` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `kullanici_adi` varchar(255) NOT NULL,
  `rol` varchar(255) NOT NULL,
  `sifre` varchar(255) NOT NULL,
  `misafir_id` bigint DEFAULT NULL,
  `personel_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKryfl60nexkvljun0rrkpkc70j` (`kullanici_adi`),
  UNIQUE KEY `UK3oos59s2oanagsfb1e32yjthy` (`misafir_id`),
  UNIQUE KEY `UKcq6dbmr5wmgypodyg9909cm68` (`personel_id`),
  CONSTRAINT `FKimgvt1u5hl9uu7jlrkmrs2kqk` FOREIGN KEY (`personel_id`) REFERENCES `personeller` (`id`),
  CONSTRAINT `FKp50s9nn7c9u3aw1wwk9hrvs4n` FOREIGN KEY (`misafir_id`) REFERENCES `misafirler` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kullanicilar`
--

LOCK TABLES `kullanicilar` WRITE;
/*!40000 ALTER TABLE `kullanicilar` DISABLE KEYS */;
/*!40000 ALTER TABLE `kullanicilar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `misafirler`
--

DROP TABLE IF EXISTS `misafirler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `misafirler` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ad` varchar(255) NOT NULL,
  `dogum_tarihi` date DEFAULT NULL,
  `e_posta` varchar(255) DEFAULT NULL,
  `soyad` varchar(255) NOT NULL,
  `tc_pasaport_no` varchar(255) DEFAULT NULL,
  `telefon` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK5g6jmra2m7uihrixjxhrt9ry8` (`tc_pasaport_no`),
  KEY `idx_misafir_eposta` (`e_posta`)
) ENGINE=InnoDB AUTO_INCREMENT=72 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `misafirler`
--

LOCK TABLES `misafirler` WRITE;
/*!40000 ALTER TABLE `misafirler` DISABLE KEYS */;
INSERT INTO `misafirler` VALUES (1,'irem',NULL,NULL,'karagöz',NULL,'05962587546'),(2,'Sude',NULL,NULL,'koçak',NULL,'05636984565'),(3,'esra','2005-07-08','esrakaraca53@gmail.com','karaca','12365478259','05966547851'),(4,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','15665448789','05963574865'),(6,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','18697856388','05963574865'),(12,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','99999999999','05963574865'),(13,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','999999999','064858565548'),(20,'nigar','1983-05-15','nigarkocak16@gmail.com','koçak','88888888','25659865846'),(21,'Metehan','2003-07-19','metehancengiz12@gmail.com','Cengiz','52548482458','524824524'),(22,'Misafir1','1980-04-30','misafir1@ornek.com','Yilmaz1','10000000001','05320000001'),(23,'Misafir2','1980-08-28','misafir2@ornek.com','Yilmaz2','10000000002','05320000002'),(24,'Misafir3','1980-12-26','misafir3@ornek.com','Yilmaz3','10000000003','05320000003'),(25,'Misafir4','1981-04-25','misafir4@ornek.com','Yilmaz4','10000000004','05320000004'),(26,'Misafir5','1981-08-23','misafir5@ornek.com','Yilmaz5','10000000005','05320000005'),(27,'Misafir6','1981-12-21','misafir6@ornek.com','Yilmaz6','10000000006','05320000006'),(28,'Misafir7','1982-04-20','misafir7@ornek.com','Yilmaz7','10000000007','05320000007'),(29,'Misafir8','1982-08-18','misafir8@ornek.com','Yilmaz8','10000000008','05320000008'),(30,'Misafir9','1982-12-16','misafir9@ornek.com','Yilmaz9','10000000009','05320000009'),(31,'Misafir10','1983-04-15','misafir10@ornek.com','Yilmaz10','10000000010','05320000010'),(32,'Misafir11','1983-08-13','misafir11@ornek.com','Yilmaz11','10000000011','05320000011'),(33,'Misafir12','1983-12-11','misafir12@ornek.com','Yilmaz12','10000000012','05320000012'),(34,'Misafir13','1984-04-09','misafir13@ornek.com','Yilmaz13','10000000013','05320000013'),(35,'Misafir14','1984-08-07','misafir14@ornek.com','Yilmaz14','10000000014','05320000014'),(36,'Misafir15','1984-12-05','misafir15@ornek.com','Yilmaz15','10000000015','05320000015'),(37,'Misafir16','1985-04-04','misafir16@ornek.com','Yilmaz16','10000000016','05320000016'),(38,'Misafir17','1985-08-02','misafir17@ornek.com','Yilmaz17','10000000017','05320000017'),(39,'Misafir18','1985-11-30','misafir18@ornek.com','Yilmaz18','10000000018','05320000018'),(40,'Misafir19','1986-03-30','misafir19@ornek.com','Yilmaz19','10000000019','05320000019'),(41,'Misafir20','1986-07-28','misafir20@ornek.com','Yilmaz20','10000000020','05320000020'),(42,'Misafir21','1986-11-25','misafir21@ornek.com','Yilmaz21','10000000021','05320000021'),(43,'Misafir22','1987-03-25','misafir22@ornek.com','Yilmaz22','10000000022','05320000022'),(44,'Misafir23','1987-07-23','misafir23@ornek.com','Yilmaz23','10000000023','05320000023'),(45,'Misafir24','1987-11-20','misafir24@ornek.com','Yilmaz24','10000000024','05320000024'),(46,'Misafir25','1988-03-19','misafir25@ornek.com','Yilmaz25','10000000025','05320000025'),(47,'Misafir26','1988-07-17','misafir26@ornek.com','Yilmaz26','10000000026','05320000026'),(48,'Misafir27','1988-11-14','misafir27@ornek.com','Yilmaz27','10000000027','05320000027'),(49,'Misafir28','1989-03-14','misafir28@ornek.com','Yilmaz28','10000000028','05320000028'),(50,'Misafir29','1989-07-12','misafir29@ornek.com','Yilmaz29','10000000029','05320000029'),(51,'Misafir30','1989-11-09','misafir30@ornek.com','Yilmaz30','10000000030','05320000030'),(52,'Misafir31','1990-03-09','misafir31@ornek.com','Yilmaz31','10000000031','05320000031'),(53,'Misafir32','1990-07-07','misafir32@ornek.com','Yilmaz32','10000000032','05320000032'),(54,'Misafir33','1990-11-04','misafir33@ornek.com','Yilmaz33','10000000033','05320000033'),(55,'Misafir34','1991-03-04','misafir34@ornek.com','Yilmaz34','10000000034','05320000034'),(56,'Misafir35','1991-07-02','misafir35@ornek.com','Yilmaz35','10000000035','05320000035'),(57,'Misafir36','1991-10-30','misafir36@ornek.com','Yilmaz36','10000000036','05320000036'),(58,'Misafir37','1992-02-27','misafir37@ornek.com','Yilmaz37','10000000037','05320000037'),(59,'Misafir38','1992-06-26','misafir38@ornek.com','Yilmaz38','10000000038','05320000038'),(60,'Misafir39','1992-10-24','misafir39@ornek.com','Yilmaz39','10000000039','05320000039'),(61,'Misafir40','1993-02-21','misafir40@ornek.com','Yilmaz40','10000000040','05320000040'),(62,'Misafir41','1993-06-21','misafir41@ornek.com','Yilmaz41','10000000041','05320000041'),(63,'Misafir42','1993-10-19','misafir42@ornek.com','Yilmaz42','10000000042','05320000042'),(64,'Misafir43','1994-02-16','misafir43@ornek.com','Yilmaz43','10000000043','05320000043'),(65,'Misafir44','1994-06-16','misafir44@ornek.com','Yilmaz44','10000000044','05320000044'),(66,'Misafir45','1994-10-14','misafir45@ornek.com','Yilmaz45','10000000045','05320000045'),(67,'Misafir46','1995-02-11','misafir46@ornek.com','Yilmaz46','10000000046','05320000046'),(68,'Misafir47','1995-06-11','misafir47@ornek.com','Yilmaz47','10000000047','05320000047'),(69,'Misafir48','1995-10-09','misafir48@ornek.com','Yilmaz48','10000000048','05320000048'),(70,'Misafir49','1996-02-06','misafir49@ornek.com','Yilmaz49','10000000049','05320000049'),(71,'Misafir50','1996-06-05','misafir50@ornek.com','Yilmaz50','10000000050','05320000050');
/*!40000 ALTER TABLE `misafirler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oda_tipleri`
--

DROP TABLE IF EXISTS `oda_tipleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oda_tipleri` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `aciklama` varchar(255) DEFAULT NULL,
  `kapasite` int NOT NULL,
  `temel_fiyat` decimal(38,2) NOT NULL,
  `tip_adi` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oda_tipleri`
--

LOCK TABLES `oda_tipleri` WRITE;
/*!40000 ALTER TABLE `oda_tipleri` DISABLE KEYS */;
INSERT INTO `oda_tipleri` VALUES (1,'2 kişilik standart konaklama',2,1000.00,'Standart Oda'),(2,'Geniş deniz manzaralı lüks oda',4,2500.00,'Suit Oda'),(3,'Teraslı, jakuzili VIP oda',6,5000.00,'Kral Dairesi');
/*!40000 ALTER TABLE `oda_tipleri` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odalar`
--

DROP TABLE IF EXISTS `odalar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odalar` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `durum` varchar(255) DEFAULT NULL,
  `kat` int NOT NULL,
  `oda_numarasi` varchar(255) NOT NULL,
  `oda_tipi_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKeidkobd4e3i83twufabksahbd` (`oda_numarasi`),
  KEY `FKri7v6bqe7yhgrl26fweakti6c` (`oda_tipi_id`),
  KEY `idx_oda_durum` (`durum`),
  KEY `idx_oda_numarasi` (`oda_numarasi`),
  CONSTRAINT `FKri7v6bqe7yhgrl26fweakti6c` FOREIGN KEY (`oda_tipi_id`) REFERENCES `oda_tipleri` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odalar`
--

LOCK TABLES `odalar` WRITE;
/*!40000 ALTER TABLE `odalar` DISABLE KEYS */;
INSERT INTO `odalar` VALUES (1,'dolu',1,'101',1),(2,'dolu',1,'102',1),(3,'dolu',2,'201',2),(4,'dolu',3,'301',3),(6,'dolu',1,'202',1),(7,'dolu',1,'203',1),(8,'dolu',1,'204',1),(9,'dolu',1,'205',1),(10,'dolu',2,'206',1),(11,'dolu',2,'207',1),(12,'dolu',2,'208',1),(13,'dolu',2,'209',1),(14,'dolu',2,'210',1),(15,'dolu',3,'211',1),(16,'dolu',3,'212',1),(17,'dolu',3,'213',1),(18,'dolu',3,'214',1),(19,'dolu',3,'215',1),(20,'dolu',4,'216',1),(21,'dolu',4,'217',1),(22,'dolu',4,'218',1),(23,'dolu',4,'219',1),(24,'dolu',4,'220',1);
/*!40000 ALTER TABLE `odalar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odemeler`
--

DROP TABLE IF EXISTS `odemeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odemeler` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rezervasyon_id` bigint NOT NULL,
  `tutar` double NOT NULL,
  `odeme_turu` varchar(255) DEFAULT NULL,
  `odeme_tarihi` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odemeler`
--

LOCK TABLES `odemeler` WRITE;
/*!40000 ALTER TABLE `odemeler` DISABLE KEYS */;
INSERT INTO `odemeler` VALUES (1,3,4500,'Kredi Kartı','2026-10-22 22:05:43'),(2,4,10500,'Kredi Kartı','2026-10-22 23:04:37'),(3,5,10500,'Kredi Kartı','2026-10-22 23:34:46');
/*!40000 ALTER TABLE `odemeler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personeller`
--

DROP TABLE IF EXISTS `personeller`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personeller` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ad` varchar(255) NOT NULL,
  `gorev` varchar(255) NOT NULL,
  `ise_giris_tarihi` date NOT NULL,
  `soyad` varchar(255) NOT NULL,
  `kullanici_adi` varchar(255) DEFAULT NULL,
  `sifre` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kullanici_adi` (`kullanici_adi`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personeller`
--

LOCK TABLES `personeller` WRITE;
/*!40000 ALTER TABLE `personeller` DISABLE KEYS */;
INSERT INTO `personeller` VALUES (1,'Ahmet','Yönetici','2024-01-15','Yılmaz','admin','admin123'),(2,'Ayşe','Resepsiyonist','2024-03-20','Kaya','resepsiyon','1234'),(3,'rukiye','Muhasebe','2026-10-22','karagöz','rukiyekaragoz','rukiye123'),(4,'demir','Resepsiyon','2026-10-24','bilir','demirbilir','demir123');
/*!40000 ALTER TABLE `personeller` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rezervasyonlar`
--

DROP TABLE IF EXISTS `rezervasyonlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rezervasyonlar` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cikis_tarihi` date NOT NULL,
  `durum` varchar(255) DEFAULT NULL,
  `giris_tarihi` date NOT NULL,
  `kisi_sayisi` int NOT NULL,
  `olusturma_tarihi` datetime(6) DEFAULT NULL,
  `misafir_id` bigint NOT NULL,
  `oda_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKlxhx5gxgmbmq5angcpxuwqltf` (`misafir_id`),
  KEY `FK5ooj07bcuagqe6x2oi0y1niod` (`oda_id`),
  KEY `idx_rezervasyon_tarihler` (`giris_tarihi`,`cikis_tarihi`),
  KEY `idx_rezervasyon_tarih` (`giris_tarihi`,`cikis_tarihi`),
  CONSTRAINT `FK5ooj07bcuagqe6x2oi0y1niod` FOREIGN KEY (`oda_id`) REFERENCES `odalar` (`id`),
  CONSTRAINT `FKlxhx5gxgmbmq5angcpxuwqltf` FOREIGN KEY (`misafir_id`) REFERENCES `misafirler` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=208 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rezervasyonlar`
--

LOCK TABLES `rezervasyonlar` WRITE;
/*!40000 ALTER TABLE `rezervasyonlar` DISABLE KEYS */;
INSERT INTO `rezervasyonlar` VALUES (1,'2026-10-24','tamamlandı','2026-10-16',0,'2026-10-22 17:19:30.355823',1,3),(2,'2026-10-24','tamamlandı','2026-10-23',0,'2026-10-22 17:45:34.917694',2,1),(3,'2026-10-25','tamamlandı','2026-10-22',0,'2026-10-22 18:40:02.393712',3,4),(4,'2026-11-07','tamamlandı','2026-10-31',0,'2026-10-22 19:47:36.560814',20,2),(5,'2026-11-07','tamamlandı','2026-10-31',0,'2026-10-22 19:50:17.229967',4,3),(6,'2026-10-24','beklemede','2026-10-24',0,'2026-10-22 20:32:23.950904',3,1),(7,'2026-10-30','beklemede','2026-10-24',0,'2026-10-22 20:34:37.285538',21,2),(8,'2023-01-06','TAMAMLANDI','2023-01-04',2,'2026-12-24 19:37:18.000000',4,11),(9,'2023-01-09','TAMAMLANDI','2023-01-07',3,'2026-12-24 19:37:18.000000',50,10),(10,'2023-01-12','TAMAMLANDI','2023-01-10',1,'2026-12-24 19:37:18.000000',47,6),(11,'2023-01-15','TAMAMLANDI','2023-01-13',2,'2026-12-24 19:37:18.000000',59,18),(12,'2023-01-18','TAMAMLANDI','2023-01-16',3,'2026-12-24 19:37:18.000000',49,15),(13,'2023-01-21','TAMAMLANDI','2023-01-19',1,'2026-12-24 19:37:18.000000',22,15),(14,'2023-01-24','TAMAMLANDI','2023-01-22',2,'2026-12-24 19:37:18.000000',35,17),(15,'2023-01-27','TAMAMLANDI','2023-01-25',3,'2026-12-24 19:37:18.000000',43,20),(16,'2023-01-30','TAMAMLANDI','2023-01-28',1,'2026-12-24 19:37:18.000000',46,8),(17,'2023-02-02','TAMAMLANDI','2023-01-31',2,'2026-12-24 19:37:18.000000',34,3),(18,'2023-02-05','TAMAMLANDI','2023-02-03',3,'2026-12-24 19:37:18.000000',48,14),(19,'2023-02-08','TAMAMLANDI','2023-02-06',1,'2026-12-24 19:37:18.000000',4,16),(20,'2023-02-11','TAMAMLANDI','2023-02-09',2,'2026-12-24 19:37:18.000000',65,6),(21,'2023-02-14','TAMAMLANDI','2023-02-12',3,'2026-12-24 19:37:18.000000',62,18),(22,'2023-02-17','TAMAMLANDI','2023-02-15',1,'2026-12-24 19:37:18.000000',28,24),(23,'2023-02-20','TAMAMLANDI','2023-02-18',2,'2026-12-24 19:37:18.000000',48,15),(24,'2023-02-23','TAMAMLANDI','2023-02-21',3,'2026-12-24 19:37:18.000000',48,7),(25,'2023-02-26','TAMAMLANDI','2023-02-24',1,'2026-12-24 19:37:18.000000',70,7),(26,'2023-03-01','TAMAMLANDI','2023-02-27',2,'2026-12-24 19:37:18.000000',53,20),(27,'2023-03-04','TAMAMLANDI','2023-03-02',3,'2026-12-24 19:37:18.000000',30,14),(28,'2023-03-07','TAMAMLANDI','2023-03-05',1,'2026-12-24 19:37:18.000000',50,17),(29,'2023-03-10','TAMAMLANDI','2023-03-08',2,'2026-12-24 19:37:18.000000',26,19),(30,'2023-03-13','TAMAMLANDI','2023-03-11',3,'2026-12-24 19:37:18.000000',13,20),(31,'2023-03-16','TAMAMLANDI','2023-03-14',1,'2026-12-24 19:37:18.000000',69,7),(32,'2023-03-19','TAMAMLANDI','2023-03-17',2,'2026-12-24 19:37:18.000000',29,18),(33,'2023-03-22','TAMAMLANDI','2023-03-20',3,'2026-12-24 19:37:18.000000',69,4),(34,'2023-03-25','TAMAMLANDI','2023-03-23',1,'2026-12-24 19:37:18.000000',26,20),(35,'2023-03-28','TAMAMLANDI','2023-03-26',2,'2026-12-24 19:37:18.000000',38,6),(36,'2023-03-31','TAMAMLANDI','2023-03-29',3,'2026-12-24 19:37:18.000000',53,11),(37,'2023-04-03','TAMAMLANDI','2023-04-01',1,'2026-12-24 19:37:18.000000',25,18),(38,'2023-04-06','TAMAMLANDI','2023-04-04',2,'2026-12-24 19:37:18.000000',38,12),(39,'2023-04-09','TAMAMLANDI','2023-04-07',3,'2026-12-24 19:37:18.000000',3,22),(40,'2023-04-12','TAMAMLANDI','2023-04-10',1,'2026-12-24 19:37:18.000000',47,16),(41,'2023-04-15','TAMAMLANDI','2023-04-13',2,'2026-12-24 19:37:18.000000',29,9),(42,'2023-04-18','TAMAMLANDI','2023-04-16',3,'2026-12-24 19:37:18.000000',38,21),(43,'2023-04-21','TAMAMLANDI','2023-04-19',1,'2026-12-24 19:37:18.000000',6,15),(44,'2023-04-24','TAMAMLANDI','2023-04-22',2,'2026-12-24 19:37:18.000000',25,14),(45,'2023-04-27','TAMAMLANDI','2023-04-25',3,'2026-12-24 19:37:18.000000',70,16),(46,'2023-04-30','TAMAMLANDI','2023-04-28',1,'2026-12-24 19:37:18.000000',44,1),(47,'2023-05-03','TAMAMLANDI','2023-05-01',2,'2026-12-24 19:37:18.000000',2,21),(48,'2023-05-06','TAMAMLANDI','2023-05-04',3,'2026-12-24 19:37:18.000000',29,17),(49,'2023-05-09','TAMAMLANDI','2023-05-07',1,'2026-12-24 19:37:18.000000',47,16),(50,'2023-05-12','TAMAMLANDI','2023-05-10',2,'2026-12-24 19:37:18.000000',51,17),(51,'2023-05-15','TAMAMLANDI','2023-05-13',3,'2026-12-24 19:37:18.000000',13,10),(52,'2023-05-18','TAMAMLANDI','2023-05-16',1,'2026-12-24 19:37:18.000000',13,22),(53,'2023-05-21','TAMAMLANDI','2023-05-19',2,'2026-12-24 19:37:18.000000',39,10),(54,'2023-05-24','TAMAMLANDI','2023-05-22',3,'2026-12-24 19:37:18.000000',41,21),(55,'2023-05-27','TAMAMLANDI','2023-05-25',1,'2026-12-24 19:37:18.000000',26,4),(56,'2023-05-30','TAMAMLANDI','2023-05-28',2,'2026-12-24 19:37:18.000000',44,17),(57,'2023-06-02','TAMAMLANDI','2023-05-31',3,'2026-12-24 19:37:18.000000',1,16),(58,'2023-06-05','TAMAMLANDI','2023-06-03',1,'2026-12-24 19:37:18.000000',32,13),(59,'2023-06-08','TAMAMLANDI','2023-06-06',2,'2026-12-24 19:37:18.000000',67,9),(60,'2023-06-11','TAMAMLANDI','2023-06-09',3,'2026-12-24 19:37:18.000000',43,15),(61,'2023-06-14','TAMAMLANDI','2023-06-12',1,'2026-12-24 19:37:18.000000',32,24),(62,'2023-06-17','TAMAMLANDI','2023-06-15',2,'2026-12-24 19:37:18.000000',25,6),(63,'2023-06-20','TAMAMLANDI','2023-06-18',3,'2026-12-24 19:37:18.000000',67,6),(64,'2023-06-23','TAMAMLANDI','2023-06-21',1,'2026-12-24 19:37:18.000000',47,24),(65,'2023-06-26','TAMAMLANDI','2023-06-24',2,'2026-12-24 19:37:18.000000',42,16),(66,'2023-06-29','TAMAMLANDI','2023-06-27',3,'2026-12-24 19:37:18.000000',49,14),(67,'2023-07-02','TAMAMLANDI','2023-06-30',1,'2026-12-24 19:37:18.000000',42,8),(68,'2023-07-05','TAMAMLANDI','2023-07-03',2,'2026-12-24 19:37:18.000000',32,6),(69,'2023-07-08','TAMAMLANDI','2023-07-06',3,'2026-12-24 19:37:18.000000',34,9),(70,'2023-07-11','TAMAMLANDI','2023-07-09',1,'2026-12-24 19:37:18.000000',49,6),(71,'2023-07-14','TAMAMLANDI','2023-07-12',2,'2026-12-24 19:37:18.000000',49,11),(72,'2023-07-17','TAMAMLANDI','2023-07-15',3,'2026-12-24 19:37:18.000000',30,17),(73,'2023-07-20','TAMAMLANDI','2023-07-18',1,'2026-12-24 19:37:18.000000',41,9),(74,'2023-07-23','TAMAMLANDI','2023-07-21',2,'2026-12-24 19:37:18.000000',28,13),(75,'2023-07-26','TAMAMLANDI','2023-07-24',3,'2026-12-24 19:37:18.000000',36,15),(76,'2023-07-29','TAMAMLANDI','2023-07-27',1,'2026-12-24 19:37:18.000000',47,21),(77,'2023-08-01','TAMAMLANDI','2023-07-30',2,'2026-12-24 19:37:18.000000',45,20),(78,'2023-08-04','TAMAMLANDI','2023-08-02',3,'2026-12-24 19:37:18.000000',70,7),(79,'2023-08-07','TAMAMLANDI','2023-08-05',1,'2026-12-24 19:37:18.000000',39,9),(80,'2023-08-10','TAMAMLANDI','2023-08-08',2,'2026-12-24 19:37:18.000000',70,10),(81,'2023-08-13','TAMAMLANDI','2023-08-11',3,'2026-12-24 19:37:18.000000',2,24),(82,'2023-08-16','TAMAMLANDI','2023-08-14',1,'2026-12-24 19:37:18.000000',27,8),(83,'2023-08-19','TAMAMLANDI','2023-08-17',2,'2026-12-24 19:37:18.000000',49,2),(84,'2023-08-22','TAMAMLANDI','2023-08-20',3,'2026-12-24 19:37:18.000000',25,16),(85,'2023-08-25','TAMAMLANDI','2023-08-23',1,'2026-12-24 19:37:18.000000',33,23),(86,'2023-08-28','TAMAMLANDI','2023-08-26',2,'2026-12-24 19:37:18.000000',62,20),(87,'2023-08-31','TAMAMLANDI','2023-08-29',3,'2026-12-24 19:37:18.000000',65,20),(88,'2023-09-03','TAMAMLANDI','2023-09-01',1,'2026-12-24 19:37:18.000000',57,22),(89,'2023-09-06','TAMAMLANDI','2023-09-04',2,'2026-12-24 19:37:18.000000',20,20),(90,'2023-09-09','TAMAMLANDI','2023-09-07',3,'2026-12-24 19:37:18.000000',69,6),(91,'2023-09-12','TAMAMLANDI','2023-09-10',1,'2026-12-24 19:37:18.000000',46,8),(92,'2023-09-15','TAMAMLANDI','2023-09-13',2,'2026-12-24 19:37:18.000000',59,1),(93,'2023-09-18','TAMAMLANDI','2023-09-16',3,'2026-12-24 19:37:18.000000',53,21),(94,'2023-09-21','TAMAMLANDI','2023-09-19',1,'2026-12-24 19:37:18.000000',36,8),(95,'2023-09-24','TAMAMLANDI','2023-09-22',2,'2026-12-24 19:37:18.000000',31,4),(96,'2023-09-27','TAMAMLANDI','2023-09-25',3,'2026-12-24 19:37:18.000000',41,7),(97,'2023-09-30','TAMAMLANDI','2023-09-28',1,'2026-12-24 19:37:18.000000',58,17),(98,'2023-10-03','TAMAMLANDI','2023-10-01',2,'2026-12-24 19:37:18.000000',70,16),(99,'2023-10-06','TAMAMLANDI','2023-10-04',3,'2026-12-24 19:37:18.000000',48,24),(100,'2023-10-09','TAMAMLANDI','2023-10-07',1,'2026-12-24 19:37:18.000000',30,9),(101,'2023-10-12','TAMAMLANDI','2023-10-10',2,'2026-12-24 19:37:18.000000',34,21),(102,'2023-10-15','TAMAMLANDI','2023-10-13',3,'2026-12-24 19:37:18.000000',66,19),(103,'2023-10-18','TAMAMLANDI','2023-10-16',1,'2026-12-24 19:37:18.000000',13,20),(104,'2023-10-21','TAMAMLANDI','2023-10-19',2,'2026-12-24 19:37:18.000000',59,15),(105,'2023-10-24','TAMAMLANDI','2023-10-22',3,'2026-12-24 19:37:18.000000',60,19),(106,'2023-10-27','TAMAMLANDI','2023-10-25',1,'2026-12-24 19:37:18.000000',51,21),(107,'2023-10-30','TAMAMLANDI','2023-10-28',2,'2026-12-24 19:37:18.000000',32,11),(108,'2023-11-02','TAMAMLANDI','2023-10-31',3,'2026-12-24 19:37:18.000000',1,2),(109,'2023-11-05','TAMAMLANDI','2023-11-03',1,'2026-12-24 19:37:18.000000',3,11),(110,'2023-11-08','TAMAMLANDI','2023-11-06',2,'2026-12-24 19:37:18.000000',6,3),(111,'2023-11-11','TAMAMLANDI','2023-11-09',3,'2026-12-24 19:37:18.000000',2,12),(112,'2023-11-14','TAMAMLANDI','2023-11-12',1,'2026-12-24 19:37:18.000000',52,21),(113,'2023-11-17','TAMAMLANDI','2023-11-15',2,'2026-12-24 19:37:18.000000',34,2),(114,'2023-11-20','TAMAMLANDI','2023-11-18',3,'2026-12-24 19:37:18.000000',37,20),(115,'2023-11-23','TAMAMLANDI','2023-11-21',1,'2026-12-24 19:37:18.000000',12,15),(116,'2023-11-26','TAMAMLANDI','2023-11-24',2,'2026-12-24 19:37:18.000000',62,24),(117,'2023-11-29','TAMAMLANDI','2023-11-27',3,'2026-12-24 19:37:18.000000',66,13),(118,'2023-12-02','TAMAMLANDI','2023-11-30',1,'2026-12-24 19:37:18.000000',61,8),(119,'2023-12-05','TAMAMLANDI','2023-12-03',2,'2026-12-24 19:37:19.000000',42,3),(120,'2023-12-08','TAMAMLANDI','2023-12-06',3,'2026-12-24 19:37:19.000000',23,12),(121,'2023-12-11','TAMAMLANDI','2023-12-09',1,'2026-12-24 19:37:19.000000',57,8),(122,'2023-12-14','TAMAMLANDI','2023-12-12',2,'2026-12-24 19:37:19.000000',29,6),(123,'2023-12-17','TAMAMLANDI','2023-12-15',3,'2026-12-24 19:37:19.000000',28,13),(124,'2023-12-20','TAMAMLANDI','2023-12-18',1,'2026-12-24 19:37:19.000000',12,8),(125,'2023-12-23','TAMAMLANDI','2023-12-21',2,'2026-12-24 19:37:19.000000',22,17),(126,'2023-12-26','TAMAMLANDI','2023-12-24',3,'2026-12-24 19:37:19.000000',66,24),(127,'2023-12-29','TAMAMLANDI','2023-12-27',1,'2026-12-24 19:37:19.000000',70,18),(128,'2024-01-01','TAMAMLANDI','2023-12-30',2,'2026-12-24 19:37:19.000000',30,24),(129,'2024-01-04','TAMAMLANDI','2024-01-02',3,'2026-12-24 19:37:19.000000',41,12),(130,'2024-01-07','TAMAMLANDI','2024-01-05',1,'2026-12-24 19:37:19.000000',13,3),(131,'2024-01-10','TAMAMLANDI','2024-01-08',2,'2026-12-24 19:37:19.000000',57,3),(132,'2024-01-13','TAMAMLANDI','2024-01-11',3,'2026-12-24 19:37:19.000000',24,1),(133,'2024-01-16','TAMAMLANDI','2024-01-14',1,'2026-12-24 19:37:19.000000',53,16),(134,'2024-01-19','TAMAMLANDI','2024-01-17',2,'2026-12-24 19:37:19.000000',46,4),(135,'2024-01-22','TAMAMLANDI','2024-01-20',3,'2026-12-24 19:37:19.000000',47,18),(136,'2024-01-25','TAMAMLANDI','2024-01-23',1,'2026-12-24 19:37:19.000000',36,21),(137,'2024-01-28','TAMAMLANDI','2024-01-26',2,'2026-12-24 19:37:19.000000',48,10),(138,'2024-01-31','TAMAMLANDI','2024-01-29',3,'2026-12-24 19:37:19.000000',30,11),(139,'2024-02-03','TAMAMLANDI','2024-02-01',1,'2026-12-24 19:37:19.000000',68,15),(140,'2024-02-06','TAMAMLANDI','2024-02-04',2,'2026-12-24 19:37:19.000000',59,17),(141,'2024-02-09','TAMAMLANDI','2024-02-07',3,'2026-12-24 19:37:19.000000',24,18),(142,'2024-02-12','TAMAMLANDI','2024-02-10',1,'2026-12-24 19:37:19.000000',36,20),(143,'2024-02-15','TAMAMLANDI','2024-02-13',2,'2026-12-24 19:37:19.000000',38,8),(144,'2024-02-18','TAMAMLANDI','2024-02-16',3,'2026-12-24 19:37:19.000000',41,13),(145,'2024-02-21','TAMAMLANDI','2024-02-19',1,'2026-12-24 19:37:19.000000',35,12),(146,'2024-02-24','TAMAMLANDI','2024-02-22',2,'2026-12-24 19:37:19.000000',27,2),(147,'2024-02-27','TAMAMLANDI','2024-02-25',3,'2026-12-24 19:37:19.000000',49,20),(148,'2024-03-01','TAMAMLANDI','2024-02-28',1,'2026-12-24 19:37:19.000000',55,9),(149,'2024-03-04','TAMAMLANDI','2024-03-02',2,'2026-12-24 19:37:19.000000',22,19),(150,'2024-03-07','TAMAMLANDI','2024-03-05',3,'2026-12-24 19:37:19.000000',71,6),(151,'2024-03-10','TAMAMLANDI','2024-03-08',1,'2026-12-24 19:37:19.000000',54,7),(152,'2024-03-13','TAMAMLANDI','2024-03-11',2,'2026-12-24 19:37:19.000000',45,17),(153,'2024-03-16','TAMAMLANDI','2024-03-14',3,'2026-12-24 19:37:19.000000',44,7),(154,'2024-03-19','TAMAMLANDI','2024-03-17',1,'2026-12-24 19:37:19.000000',61,13),(155,'2024-03-22','TAMAMLANDI','2024-03-20',2,'2026-12-24 19:37:19.000000',65,20),(156,'2024-03-25','TAMAMLANDI','2024-03-23',3,'2026-12-24 19:37:19.000000',69,23),(157,'2024-03-28','TAMAMLANDI','2024-03-26',1,'2026-12-24 19:37:19.000000',42,11),(158,'2024-03-31','TAMAMLANDI','2024-03-29',2,'2026-12-24 19:37:19.000000',12,2),(159,'2024-04-03','TAMAMLANDI','2024-04-01',3,'2026-12-24 19:37:19.000000',30,18),(160,'2024-04-06','TAMAMLANDI','2024-04-04',1,'2026-12-24 19:37:19.000000',27,21),(161,'2024-04-09','TAMAMLANDI','2024-04-07',2,'2026-12-24 19:37:19.000000',58,19),(162,'2024-04-12','TAMAMLANDI','2024-04-10',3,'2026-12-24 19:37:19.000000',51,11),(163,'2024-04-15','TAMAMLANDI','2024-04-13',1,'2026-12-24 19:37:19.000000',38,20),(164,'2024-04-18','TAMAMLANDI','2024-04-16',2,'2026-12-24 19:37:19.000000',66,16),(165,'2024-04-21','TAMAMLANDI','2024-04-19',3,'2026-12-24 19:37:19.000000',56,7),(166,'2024-04-24','TAMAMLANDI','2024-04-22',1,'2026-12-24 19:37:19.000000',44,3),(167,'2024-04-27','TAMAMLANDI','2024-04-25',2,'2026-12-24 19:37:19.000000',20,19),(168,'2024-04-30','TAMAMLANDI','2024-04-28',3,'2026-12-24 19:37:19.000000',67,13),(169,'2024-05-03','TAMAMLANDI','2024-05-01',1,'2026-12-24 19:37:19.000000',53,8),(170,'2024-05-06','TAMAMLANDI','2024-05-04',2,'2026-12-24 19:37:19.000000',21,14),(171,'2024-05-09','TAMAMLANDI','2024-05-07',3,'2026-12-24 19:37:19.000000',68,23),(172,'2024-05-12','TAMAMLANDI','2024-05-10',1,'2026-12-24 19:37:19.000000',49,6),(173,'2024-05-15','TAMAMLANDI','2024-05-13',2,'2026-12-24 19:37:19.000000',42,2),(174,'2024-05-18','TAMAMLANDI','2024-05-16',3,'2026-12-24 19:37:19.000000',71,17),(175,'2024-05-21','TAMAMLANDI','2024-05-19',1,'2026-12-24 19:37:19.000000',53,8),(176,'2024-05-24','TAMAMLANDI','2024-05-22',2,'2026-12-24 19:37:19.000000',46,17),(177,'2024-05-27','TAMAMLANDI','2024-05-25',3,'2026-12-24 19:37:19.000000',24,7),(178,'2024-05-30','TAMAMLANDI','2024-05-28',1,'2026-12-24 19:37:19.000000',31,21),(179,'2024-06-02','TAMAMLANDI','2024-05-31',2,'2026-12-24 19:37:19.000000',49,14),(180,'2024-06-05','TAMAMLANDI','2024-06-03',3,'2026-12-24 19:37:19.000000',34,2),(181,'2024-06-08','TAMAMLANDI','2024-06-06',1,'2026-12-24 19:37:19.000000',37,17),(182,'2024-06-11','TAMAMLANDI','2024-06-09',2,'2026-12-24 19:37:19.000000',55,24),(183,'2024-06-14','TAMAMLANDI','2024-06-12',3,'2026-12-24 19:37:19.000000',41,9),(184,'2024-06-17','TAMAMLANDI','2024-06-15',1,'2026-12-24 19:37:19.000000',21,14),(185,'2024-06-20','TAMAMLANDI','2024-06-18',2,'2026-12-24 19:37:19.000000',42,14),(186,'2024-06-23','TAMAMLANDI','2024-06-21',3,'2026-12-24 19:37:19.000000',62,3),(187,'2024-06-26','TAMAMLANDI','2024-06-24',1,'2026-12-24 19:37:19.000000',60,22),(188,'2024-06-29','TAMAMLANDI','2024-06-27',2,'2026-12-24 19:37:19.000000',21,3),(189,'2024-07-02','TAMAMLANDI','2024-06-30',3,'2026-12-24 19:37:19.000000',2,20),(190,'2024-07-05','TAMAMLANDI','2024-07-03',1,'2026-12-24 19:37:19.000000',61,3),(191,'2024-07-08','TAMAMLANDI','2024-07-06',2,'2026-12-24 19:37:19.000000',60,22),(192,'2024-07-11','TAMAMLANDI','2024-07-09',3,'2026-12-24 19:37:19.000000',60,11),(193,'2024-07-14','TAMAMLANDI','2024-07-12',1,'2026-12-24 19:37:19.000000',71,2),(194,'2024-07-17','TAMAMLANDI','2024-07-15',2,'2026-12-24 19:37:19.000000',58,9),(195,'2024-07-20','TAMAMLANDI','2024-07-18',3,'2026-12-24 19:37:19.000000',60,8),(196,'2024-07-23','TAMAMLANDI','2024-07-21',1,'2026-12-24 19:37:19.000000',67,3),(197,'2024-07-26','TAMAMLANDI','2024-07-24',2,'2026-12-24 19:37:19.000000',40,4),(198,'2024-07-29','TAMAMLANDI','2024-07-27',3,'2026-12-24 19:37:19.000000',40,18),(199,'2024-08-01','TAMAMLANDI','2024-07-30',1,'2026-12-24 19:37:19.000000',52,4),(200,'2024-08-04','TAMAMLANDI','2024-08-02',2,'2026-12-24 19:37:19.000000',20,6),(201,'2024-08-07','TAMAMLANDI','2024-08-05',3,'2026-12-24 19:37:19.000000',4,10),(202,'2024-08-10','TAMAMLANDI','2024-08-08',1,'2026-12-24 19:37:19.000000',56,16),(203,'2024-08-13','TAMAMLANDI','2024-08-11',2,'2026-12-24 19:37:19.000000',50,22),(204,'2024-08-16','TAMAMLANDI','2024-08-14',3,'2026-12-24 19:37:19.000000',56,22),(205,'2024-08-19','TAMAMLANDI','2024-08-17',1,'2026-12-24 19:37:19.000000',3,23),(206,'2024-08-22','TAMAMLANDI','2024-08-20',2,'2026-12-24 19:37:19.000000',40,24),(207,'2024-08-25','TAMAMLANDI','2024-08-23',3,'2026-12-24 19:37:19.000000',27,2);
/*!40000 ALTER TABLE `rezervasyonlar` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_cakisan_rezervasyon_engelle` BEFORE INSERT ON `rezervasyonlar` FOR EACH ROW BEGIN
    DECLARE kayit_sayisi INT;

    -- Yeni eklenmek istenen rezervasyonun tarihleri, o odadaki mevcut onaylı/bekleyen rezervasyonlarla kesişiyor mu diye bakıyoruz
    SELECT COUNT(*) INTO kayit_sayisi
    FROM rezervasyonlar
    WHERE oda_id = NEW.oda_id
      AND durum != 'iptal'
      AND (NEW.giris_tarihi < cikis_tarihi AND NEW.cikis_tarihi > giris_tarihi);

    -- Eğer kesişen bir kayıt varsa (sayı 0'dan büyükse) hata fırlat ve işlemi durdur
    IF kayit_sayisi > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'HATA: Bu oda seçilen tarihler arasında zaten dolu! Çakışan rezervasyon yapılamaz.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_log_rezervasyon_ekle` AFTER INSERT ON `rezervasyonlar` FOR EACH ROW BEGIN
    INSERT INTO islem_loglari (tablo_adi, islem_tipi, islem_tarihi, aciklama)
    VALUES ('rezervasyonlar', 'INSERT', NOW(), CONCAT(NEW.id, ' numaralı yeni rezervasyon oluşturuldu.'));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_rezervasyon_eklendiginde` AFTER INSERT ON `rezervasyonlar` FOR EACH ROW BEGIN
    -- Yeni rezervasyon yapıldığında odayı "dolu" olarak işaretle
    UPDATE odalar SET durum = 'dolu' WHERE id = NEW.oda_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_rezervasyon_iptal` AFTER UPDATE ON `rezervasyonlar` FOR EACH ROW BEGIN
    -- Eğer durum 'iptal' olarak güncellendiyse odayı tekrar boşa çıkar
    IF NEW.durum = 'iptal' THEN
        UPDATE odalar SET durum = 'boş' WHERE id = NEW.oda_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trig_checkout_temizlik` AFTER UPDATE ON `rezervasyonlar` FOR EACH ROW BEGIN
    -- Eğer rezervasyon durumu güncellendiyse ve çıkış yapıldıysa (veya durum değiştiyse)
    IF NEW.durum != OLD.durum AND (NEW.durum = 'cikis' OR NEW.durum = 'tamamlandi') THEN
        UPDATE odalar 
        SET durum = 'temizlikte' 
        WHERE id = NEW.oda_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `sezon_fiyatlari`
--

DROP TABLE IF EXISTS `sezon_fiyatlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sezon_fiyatlari` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `baslangic_tarihi` date NOT NULL,
  `bitis_tarihi` date NOT NULL,
  `gecelik_fiyat` decimal(38,2) NOT NULL,
  `oda_tipi_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK4j0hg4boqrvaxx4hyh99epj7q` (`oda_tipi_id`),
  CONSTRAINT `FK4j0hg4boqrvaxx4hyh99epj7q` FOREIGN KEY (`oda_tipi_id`) REFERENCES `oda_tipleri` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sezon_fiyatlari`
--

LOCK TABLES `sezon_fiyatlari` WRITE;
/*!40000 ALTER TABLE `sezon_fiyatlari` DISABLE KEYS */;
/*!40000 ALTER TABLE `sezon_fiyatlari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temizlik_kayitlari`
--

DROP TABLE IF EXISTS `temizlik_kayitlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temizlik_kayitlari` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `durum` varchar(255) NOT NULL,
  `tarih` datetime(6) NOT NULL,
  `oda_id` bigint NOT NULL,
  `personel_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKlvj8cmohb50q2gfcwhdhqx6yv` (`oda_id`),
  KEY `FK7pekyxvbtj4lebte6yxt40n5o` (`personel_id`),
  CONSTRAINT `FK7pekyxvbtj4lebte6yxt40n5o` FOREIGN KEY (`personel_id`) REFERENCES `personeller` (`id`),
  CONSTRAINT `FKlvj8cmohb50q2gfcwhdhqx6yv` FOREIGN KEY (`oda_id`) REFERENCES `odalar` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temizlik_kayitlari`
--

LOCK TABLES `temizlik_kayitlari` WRITE;
/*!40000 ALTER TABLE `temizlik_kayitlari` DISABLE KEYS */;
/*!40000 ALTER TABLE `temizlik_kayitlari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_bugun_giris_cikis_yapanlar`
--

DROP TABLE IF EXISTS `vw_bugun_giris_cikis_yapanlar`;
/*!50001 DROP VIEW IF EXISTS `vw_bugun_giris_cikis_yapanlar`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_bugun_giris_cikis_yapanlar` AS SELECT 
 1 AS `ad`,
 1 AS `soyad`,
 1 AS `telefon`,
 1 AS `oda_numarasi`,
 1 AS `giris_tarihi`,
 1 AS `cikis_tarihi`,
 1 AS `islem_turu`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_oda_durum_ve_temizlik`
--

DROP TABLE IF EXISTS `vw_oda_durum_ve_temizlik`;
/*!50001 DROP VIEW IF EXISTS `vw_oda_durum_ve_temizlik`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_oda_durum_ve_temizlik` AS SELECT 
 1 AS `oda_numarasi`,
 1 AS `tip_adi`,
 1 AS `kat`,
 1 AS `oda_durumu`,
 1 AS `son_temizlik_tarihi`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'otel_rezervasyon'
--
/*!50106 SET @save_time_zone= @@TIME_ZONE */ ;
/*!50106 DROP EVENT IF EXISTS `otomatik_oda_temizligi` */;
DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;;
/*!50003 SET character_set_client  = utf8mb4 */ ;;
/*!50003 SET character_set_results = utf8mb4 */ ;;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;;
/*!50003 SET @saved_time_zone      = @@time_zone */ ;;
/*!50003 SET time_zone             = 'SYSTEM' */ ;;
/*!50106 CREATE*/ /*!50117 DEFINER=`root`@`localhost`*/ /*!50106 EVENT `otomatik_oda_temizligi` ON SCHEDULE EVERY 1 MINUTE STARTS '2026-10-22 23:11:00' ON COMPLETION NOT PRESERVE ENABLE DO UPDATE odalar 
    SET durum = 'boş' 
    WHERE durum = 'temizlikte' */ ;;
/*!50003 SET time_zone             = @saved_time_zone */ ;;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;;
/*!50003 SET character_set_client  = @saved_cs_client */ ;;
/*!50003 SET character_set_results = @saved_cs_results */ ;;
/*!50003 SET collation_connection  = @saved_col_connection */ ;;
DELIMITER ;
/*!50106 SET TIME_ZONE= @save_time_zone */ ;

--
-- Dumping routines for database 'otel_rezervasyon'
--
/*!50003 DROP PROCEDURE IF EXISTS `prc_checkout_yap` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `prc_checkout_yap`(IN p_rezervasyon_id BIGINT)
BEGIN
    DECLARE v_oda_id BIGINT;
    DECLARE v_giris DATE;
    DECLARE v_cikis DATE;
    DECLARE v_gun_sayisi INT;
    DECLARE v_toplam_tutar DECIMAL(10,2) DEFAULT 1500.00;
    
    -- Hata durumunda -1 döndürüp Java'nın çökmesini engelliyoruz
    DECLARE exit handler for sqlexception
    BEGIN
        ROLLBACK;
        SELECT -1.0 AS OdenecekTutar;
    END;

    START TRANSACTION;
    
    SELECT oda_id, giris_tarihi, cikis_tarihi 
    INTO v_oda_id, v_giris, v_cikis 
    FROM rezervasyonlar WHERE id = p_rezervasyon_id;
    
    SET v_gun_sayisi = COALESCE(DATEDIFF(v_cikis, v_giris), 1);
    IF v_gun_sayisi <= 0 THEN SET v_gun_sayisi = 1; END IF; 
    SET v_toplam_tutar = v_gun_sayisi * 1500.00;
    
    UPDATE rezervasyonlar SET durum = 'tamamlandı' WHERE id = p_rezervasyon_id;
    UPDATE odalar SET durum = 'temizlikte' WHERE id = v_oda_id;

    -- Parayı KUSURSUZ tabloya yazıyoruz
    INSERT INTO odemeler (rezervasyon_id, tutar, odeme_turu, odeme_tarihi) 
    VALUES (p_rezervasyon_id, v_toplam_tutar, 'Kredi Kartı', NOW());
    
    COMMIT;
    SELECT v_toplam_tutar AS OdenecekTutar;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aylik_rapor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aylik_rapor`()
BEGIN
    -- Müşterilerin giriş tarihine göre aylık gruplama yaparak toplam konaklama, geceleme ve geliri hesaplar
    SELECT 
        DATE_FORMAT(k.gercek_giris_zamani, '%Y-%m') AS Rapor_Ayi,
        COUNT(DISTINCT k.id) AS Toplam_Konaklama_Sayisi,
        SUM(DATEDIFF(k.gercek_cikis_zamani, k.gercek_giris_zamani)) AS Satilan_Toplam_Gece,
        IFNULL(SUM(o.tutar), 0) AS Toplam_Aylik_Gelir_TL
    FROM konaklamalar k
    LEFT JOIN odemeler o ON k.id = o.konaklama_id
    WHERE k.gercek_cikis_zamani IS NOT NULL
    GROUP BY DATE_FORMAT(k.gercek_giris_zamani, '%Y-%m')
    ORDER BY Rapor_Ayi DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_bos_odalari_getir` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_bos_odalari_getir`(
    IN p_baslangic_tarihi DATE,
    IN p_bitis_tarihi DATE,
    IN p_oda_tipi_adi VARCHAR(50)
)
BEGIN
    -- Seçilen oda tipine ait ve belirtilen tarihlerde 'iptal' olmamış hiçbir rezervasyonu BULUNMAYAN odaları listeler
    SELECT o.oda_numarasi, o.kat, ot.tip_adi, o.durum
    FROM odalar o
    JOIN oda_tipleri ot ON o.oda_tipi_id = ot.id
    WHERE ot.tip_adi = p_oda_tipi_adi
      AND o.id NOT IN (
          SELECT r.oda_id 
          FROM rezervasyonlar r 
          WHERE r.durum != 'iptal' 
            AND (p_baslangic_tarihi < r.cikis_tarihi AND p_bitis_tarihi > r.giris_tarihi)
      );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_checkout_islemi` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_checkout_islemi`(
    IN p_konaklama_id BIGINT,
    IN p_tutar DECIMAL(10,2),
    IN p_odeme_turu VARCHAR(50)
)
BEGIN
    -- HATA YAKALAYICI: Eğer aşağıdaki 3 işlemden herhangi birinde hata çıkarsa, 
    -- her şeyi geri al (ROLLBACK) ve işlemi iptal et.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'HATA OLUŞTU! İşlem yarım kaldı, tüm adımlar geri alındı (ROLLBACK).' AS Islem_Sonucu;
    END;

    -- İşlemi Başlat (Zinciri kuruyoruz)
    START TRANSACTION;

    -- 1. ADIM: Konaklamayı kapat (Gerçek çıkış zamanını şu an olarak kaydet)
    UPDATE konaklamalar 
    SET gercek_cikis_zamani = NOW() 
    WHERE id = p_konaklama_id;

    -- 2. ADIM: Ödemeyi kaydet
    INSERT INTO odemeler (konaklama_id, tutar, odeme_turu, tarih)
    VALUES (p_konaklama_id, p_tutar, p_odeme_turu, NOW());

    -- 3. ADIM: Oda durumunu güncelle (Odayı temizlikte statüsüne çek)
    UPDATE odalar 
    SET durum = 'temizlikte' 
    WHERE id = (
        SELECT oda_id FROM rezervasyonlar 
        WHERE id = (SELECT rezervasyon_id FROM konaklamalar WHERE id = p_konaklama_id)
    );

    -- Her şey sorunsuz çalıştıysa, verileri kalıcı olarak kaydet (COMMIT)
    COMMIT;
    SELECT 'Check-out başarıyla tamamlandı, ödeme kaydedildi ve oda temizliğe alındı.' AS Islem_Sonucu;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_toplam_tutar_hesapla` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_toplam_tutar_hesapla`(
    IN p_konaklama_id BIGINT
)
BEGIN
    DECLARE v_toplam_oda_tutari DECIMAL(10,2) DEFAULT 0;
    DECLARE v_toplam_ek_hizmet DECIMAL(10,2) DEFAULT 0;
    DECLARE v_genel_toplam DECIMAL(10,2) DEFAULT 0;
    
    DECLARE v_giris DATE;
    DECLARE v_cikis DATE;
    DECLARE v_oda_tipi_id BIGINT;
    DECLARE v_su_anki_tarih DATE;
    DECLARE v_gunluk_fiyat DECIMAL(10,2);
    
    -- 1. Rezervasyon tarihlerini ve oda tipini alıyoruz
    SELECT r.giris_tarihi, r.cikis_tarihi, o.oda_tipi_id
    INTO v_giris, v_cikis, v_oda_tipi_id
    FROM konaklamalar k
    JOIN rezervasyonlar r ON k.rezervasyon_id = r.id
    JOIN odalar o ON r.oda_id = o.id
    WHERE k.id = p_konaklama_id;
    
    -- 2. Oda Ücretini Hesapla (Döngü ile gün gün sezon fiyatını buluyoruz)
    SET v_su_anki_tarih = v_giris;
    
    WHILE v_su_anki_tarih < v_cikis DO
        -- O güne ait sezon fiyatını bul (Eğer sezon fiyatı yoksa odanın temel fiyatını al)
        SELECT IFNULL(MAX(gecelik_fiyat), (SELECT temel_fiyat FROM oda_tipleri WHERE id = v_oda_tipi_id))
        INTO v_gunluk_fiyat
        FROM sezon_fiyatlari
        WHERE oda_tipi_id = v_oda_tipi_id
          AND v_su_anki_tarih BETWEEN baslangic_tarihi AND bitis_tarihi;
          
        SET v_toplam_oda_tutari = v_toplam_oda_tutari + IFNULL(v_gunluk_fiyat, 0);
        SET v_su_anki_tarih = DATE_ADD(v_su_anki_tarih, INTERVAL 1 DAY); -- Bir sonraki güne geç
    END WHILE;
    
    -- 3. Ek Hizmet (Minibar, Spa vb.) Ücretlerini Hesapla
    SELECT IFNULL(SUM(kh.adet * eh.birim_fiyat), 0)
    INTO v_toplam_ek_hizmet
    FROM konaklama_hizmetleri kh
    JOIN ek_hizmetler eh ON kh.ek_hizmet_id = eh.id
    WHERE kh.konaklama_id = p_konaklama_id;
    
    -- 4. Genel Toplamı Bul ve Ekrana Bas
    SET v_genel_toplam = v_toplam_oda_tutari + v_toplam_ek_hizmet;
    
    SELECT 
        p_konaklama_id AS Konaklama_Numarasi,
        v_toplam_oda_tutari AS Toplam_Oda_Tutari_TL,
        v_toplam_ek_hizmet AS Ek_Hizmet_Tutari_TL,
        v_genel_toplam AS Odenecek_Genel_Toplam_TL;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_bugun_giris_cikis_yapanlar`
--

/*!50001 DROP VIEW IF EXISTS `vw_bugun_giris_cikis_yapanlar`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_bugun_giris_cikis_yapanlar` AS select `m`.`ad` AS `ad`,`m`.`soyad` AS `soyad`,`m`.`telefon` AS `telefon`,`o`.`oda_numarasi` AS `oda_numarasi`,`r`.`giris_tarihi` AS `giris_tarihi`,`r`.`cikis_tarihi` AS `cikis_tarihi`,(case when (`r`.`giris_tarihi` = curdate()) then 'Giriş Yapacak' when (`r`.`cikis_tarihi` = curdate()) then 'Çıkış Yapacak' end) AS `islem_turu` from ((`rezervasyonlar` `r` join `misafirler` `m` on((`r`.`misafir_id` = `m`.`id`))) join `odalar` `o` on((`r`.`oda_id` = `o`.`id`))) where ((`r`.`giris_tarihi` = curdate()) or (`r`.`cikis_tarihi` = curdate())) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_oda_durum_ve_temizlik`
--

/*!50001 DROP VIEW IF EXISTS `vw_oda_durum_ve_temizlik`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_oda_durum_ve_temizlik` AS select `o`.`oda_numarasi` AS `oda_numarasi`,`ot`.`tip_adi` AS `tip_adi`,`o`.`kat` AS `kat`,`o`.`durum` AS `oda_durumu`,max(`tk`.`tarih`) AS `son_temizlik_tarihi` from ((`odalar` `o` join `oda_tipleri` `ot` on((`o`.`oda_tipi_id` = `ot`.`id`))) left join `temizlik_kayitlari` `tk` on((`o`.`id` = `tk`.`oda_id`))) group by `o`.`id`,`o`.`oda_numarasi`,`ot`.`tip_adi`,`o`.`kat`,`o`.`durum` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-24 19:41:33
