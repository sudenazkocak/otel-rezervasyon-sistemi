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
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `islem_loglari`
--

LOCK TABLES `islem_loglari` WRITE;
/*!40000 ALTER TABLE `islem_loglari` DISABLE KEYS */;
INSERT INTO `islem_loglari` VALUES (1,'1 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 20:19:30.000000','INSERT','rezervasyonlar'),(2,'2 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 20:45:34.000000','INSERT','rezervasyonlar'),(3,'3 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 21:40:02.000000','INSERT','rezervasyonlar'),(4,'4 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 22:47:36.000000','INSERT','rezervasyonlar'),(5,'5 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 22:50:17.000000','INSERT','rezervasyonlar'),(6,'6 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 23:32:23.000000','INSERT','rezervasyonlar'),(7,'7 numaralı yeni rezervasyon oluşturuldu.','2026-10-22 23:34:37.000000','INSERT','rezervasyonlar');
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
  UNIQUE KEY `UK5g6jmra2m7uihrixjxhrt9ry8` (`tc_pasaport_no`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `misafirler`
--

LOCK TABLES `misafirler` WRITE;
/*!40000 ALTER TABLE `misafirler` DISABLE KEYS */;
INSERT INTO `misafirler` VALUES (1,'irem',NULL,NULL,'karagöz',NULL,'05962587546'),(2,'Sude',NULL,NULL,'koçak',NULL,'05636984565'),(3,'esra','2005-07-08','esrakaraca53@gmail.com','karaca','12365478259','05966547851'),(4,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','15665448789','05963574865'),(6,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','18697856388','05963574865'),(12,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','99999999999','05963574865'),(13,'zeynep','2002-09-02','zeynepkaragoz28@gmail.com','karagöz','999999999','064858565548'),(20,'nigar','1983-05-15','nigarkocak16@gmail.com','koçak','88888888','25659865846'),(21,'Metehan','2003-07-19','metehancengiz12@gmail.com','Cengiz','52548482458','524824524');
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
  CONSTRAINT `FKri7v6bqe7yhgrl26fweakti6c` FOREIGN KEY (`oda_tipi_id`) REFERENCES `oda_tipleri` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odalar`
--

LOCK TABLES `odalar` WRITE;
/*!40000 ALTER TABLE `odalar` DISABLE KEYS */;
INSERT INTO `odalar` VALUES (1,'dolu',1,'101',1),(2,'dolu',1,'102',1),(3,'boş',2,'201',2),(4,'boş',3,'301',3);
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
  CONSTRAINT `FK5ooj07bcuagqe6x2oi0y1niod` FOREIGN KEY (`oda_id`) REFERENCES `odalar` (`id`),
  CONSTRAINT `FKlxhx5gxgmbmq5angcpxuwqltf` FOREIGN KEY (`misafir_id`) REFERENCES `misafirler` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rezervasyonlar`
--

LOCK TABLES `rezervasyonlar` WRITE;
/*!40000 ALTER TABLE `rezervasyonlar` DISABLE KEYS */;
INSERT INTO `rezervasyonlar` VALUES (1,'2026-10-24','tamamlandı','2026-10-16',0,'2026-10-22 17:19:30.355823',1,3),(2,'2026-10-24','tamamlandı','2026-10-23',0,'2026-10-22 17:45:34.917694',2,1),(3,'2026-10-25','tamamlandı','2026-10-22',0,'2026-10-22 18:40:02.393712',3,4),(4,'2026-11-07','tamamlandı','2026-10-31',0,'2026-10-22 19:47:36.560814',20,2),(5,'2026-11-07','tamamlandı','2026-10-31',0,'2026-10-22 19:50:17.229967',4,3),(6,'2026-10-24','beklemede','2026-10-24',0,'2026-10-22 20:32:23.950904',3,1),(7,'2026-10-30','beklemede','2026-10-24',0,'2026-10-22 20:34:37.285538',21,2);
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

-- Dump completed on 2026-12-14 22:19:08
