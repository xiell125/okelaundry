-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_okelaundry
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banners` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `caption` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
INSERT INTO `banners` VALUES (8,'banners/4BOeyjSy8115rPPElqx3sowBEBqZSFyB6VdBYRIu.png',NULL,NULL,2,'2026-06-11 09:55:19','2026-06-11 09:55:19'),(9,'banners/5ebLEK1VzCZjhXM53xy33q0GosHnidZTSH0XzI6j.png',NULL,NULL,1,'2026-06-11 09:56:13','2026-06-11 09:56:13'),(10,'banners/rP4B4AqXEnlbQtlJGQACWOipnFdvqeB3kU1NaJhW.jpg',NULL,NULL,3,'2026-06-11 09:57:12','2026-06-11 09:57:12'),(11,'banners/gdLcTCtjey8Yq6U7KUblolZpiF8m1nqM4MYV6B7R.jpg',NULL,NULL,4,'2026-06-11 09:57:50','2026-06-11 09:57:50'),(12,'banners/1JnRWTF9r5ahNfxytTU5fyDXkH3OaPzotlmyZ19m.jpg',NULL,NULL,5,'2026-06-11 10:06:24','2026-06-11 10:06:24'),(13,'banners/F5hPoWpl6fFPsQkY3uCRqPgNdcyO3r1wcYwOEFCn.jpg',NULL,NULL,6,'2026-06-11 10:07:21','2026-06-11 10:07:21'),(14,'banners/nIe06CjN11V3aYvz4Xj0jHeTS3Z6f5gAs6Y2W0NX.jpg',NULL,NULL,7,'2026-06-11 10:14:01','2026-06-11 10:14:01'),(15,'banners/5j8Z4Jr0IDZrTn0480TRwwxz2XS17SNja7yHmnjE.jpg',NULL,NULL,8,'2026-06-11 10:16:11','2026-06-11 10:16:11'),(16,'banners/Yh2nBPr28vJMQX0B8UOghAt2BfuOrFAL7i92JCBT.jpg',NULL,NULL,9,'2026-06-11 10:22:47','2026-06-11 10:22:47'),(17,'banners/bgsol5x07O5RFL5BsGFI5r1dGqf6yKUEtajWQi9N.jpg',NULL,NULL,10,'2026-06-11 10:27:18','2026-06-11 10:27:18');
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('okelaundry-cache-32bc5bd371230789d4464623287be71cb5f20662','i:1;',1781191569),('okelaundry-cache-32bc5bd371230789d4464623287be71cb5f20662:timer','i:1781191569;',1781191569),('okelaundry-cache-356a192b7913b04c54574d18c28d46e6395428ab','i:6;',1781201604),('okelaundry-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer','i:1781201604;',1781201604),('okelaundry-cache-5c785c036466adea360111aa28563bfd556b5fba','i:1;',1781193650),('okelaundry-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1781193650;',1781193650),('okelaundry-cache-ea857fe1badfdded8e0e7ac44ca4f3a90bd119da','i:1;',1781199392),('okelaundry-cache-ea857fe1badfdded8e0e7ac44ca4f3a90bd119da:timer','i:1781199392;',1781199392),('okelaundry-cache-settings.all','a:10:{s:9:\"logo_path\";N;s:12:\"favicon_path\";s:53:\"branding/BwyMHaxxRtf3eWoGNcOHjApUKFQNxJDnSgVg9Z5m.png\";s:10:\"mitra_name\";s:11:\"OKE Laundry\";s:13:\"mitra_address\";s:65:\"Jl. Poin Mas, Mampang, Pancoran Mas, Kota Depok, Jawa Barat 16433\";s:11:\"mitra_phone\";s:12:\"081387736881\";s:11:\"mitra_hours\";s:30:\"Setiap hari, 08.00 - 18.00 WIB\";s:9:\"mitra_lat\";s:8:\"-6.39778\";s:9:\"mitra_lng\";s:9:\"106.79769\";s:17:\"mitra_cost_per_km\";s:4:\"3500\";s:20:\"mitra_free_radius_km\";s:1:\"2\";}',1781201006);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `couriers`
--

DROP TABLE IF EXISTS `couriers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `couriers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `couriers`
--

LOCK TABLES `couriers` WRITE;
/*!40000 ALTER TABLE `couriers` DISABLE KEYS */;
INSERT INTO `couriers` VALUES (1,'Anto','0899999999','2026-06-07 09:36:56','2026-06-07 09:36:56'),(2,'Bambang','0888888888','2026-06-07 09:36:56','2026-06-07 09:36:56');
/*!40000 ALTER TABLE `couriers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Miftah','08696969','stt nf',NULL,NULL,'2026-06-10 01:15:13','2026-06-10 01:15:13'),(2,'subarjo','0812345678','jalan panti asuhan gang t ardawih',-6.3551651297,106.84578497088,'2026-06-10 01:32:27','2026-06-11 10:54:49'),(3,'riski','0812345679',NULL,-6.3651170786943,106.8460747647,'2026-06-10 02:32:29','2026-06-10 02:32:29'),(4,'Soeki','08198765432',NULL,-6.3903608837369,106.81378164396,'2026-06-11 03:13:11','2026-06-11 03:13:11'),(5,'niko','081387736881',NULL,-6.3648142578496,106.84462510002,'2026-06-11 06:08:38','2026-06-11 06:13:24'),(6,'Faris','081387736881','Jalan mataram raya dekat yaspen tugu ibu depok 2 rt 3 rw 5 no 52',-6.4272128728934,106.77940175402,'2026-06-11 08:30:14','2026-06-11 08:34:19'),(7,'umar','081312141516','pakansari',-6.4957482710814,106.83320034722,'2026-06-11 10:52:16','2026-06-11 10:53:05');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_06_06_182201_create_customers_table',1),(5,'2026_06_06_182202_create_order_statuses_table',1),(6,'2026_06_06_182202_create_orders_table',1),(7,'2026_06_06_190254_create_couriers_table_and_add_to_orders',1),(8,'2026_06_10_000000_create_order_status_histories_table',2),(9,'2026_06_11_000000_create_banners_table',3),(10,'2026_06_11_010000_create_settings_table',4);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_status_histories`
--

DROP TABLE IF EXISTS `order_status_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_status_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `status_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `process_stage` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_status_histories_order_id_foreign` (`order_id`),
  CONSTRAINT `order_status_histories_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_status_histories`
--

LOCK TABLES `order_status_histories` WRITE;
/*!40000 ALTER TABLE `order_status_histories` DISABLE KEYS */;
INSERT INTO `order_status_histories` VALUES (1,4,'jemput',NULL,'2026-06-11 03:14:43','2026-06-11 03:14:43'),(2,4,'antar',NULL,'2026-06-11 03:19:37','2026-06-11 03:19:37'),(3,5,'ditolak',NULL,'2026-06-11 06:10:31','2026-06-11 06:10:31'),(4,6,'jemput',NULL,'2026-06-11 08:31:55','2026-06-11 08:31:55'),(5,7,'jemput',NULL,'2026-06-11 10:53:26','2026-06-11 10:53:26'),(6,3,'proses','setrika','2026-06-11 10:55:51','2026-06-11 10:55:51'),(7,3,'antar',NULL,'2026-06-11 10:56:24','2026-06-11 10:56:24');
/*!40000 ALTER TABLE `order_status_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_statuses`
--

DROP TABLE IF EXISTS `order_statuses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_statuses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `status_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_statuses_status_name_unique` (`status_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_statuses`
--

LOCK TABLES `order_statuses` WRITE;
/*!40000 ALTER TABLE `order_statuses` DISABLE KEYS */;
INSERT INTO `order_statuses` VALUES (1,'jemput','2026-06-07 09:36:56','2026-06-07 09:36:56'),(2,'proses','2026-06-07 09:36:56','2026-06-07 09:36:56'),(3,'antar','2026-06-07 09:36:56','2026-06-07 09:36:56'),(4,'selesai','2026-06-07 09:36:56','2026-06-07 09:36:56'),(5,'ditolak','2026-06-07 09:36:56','2026-06-07 09:36:56');
/*!40000 ALTER TABLE `order_statuses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `receipt_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `status_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `courier_id` bigint unsigned DEFAULT NULL,
  `order_date` datetime NOT NULL,
  `distance` double NOT NULL DEFAULT '0',
  `shipping_cost` double NOT NULL DEFAULT '0',
  `note` text COLLATE utf8mb4_unicode_ci,
  `process_stage` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_receipt_number_unique` (`receipt_number`),
  KEY `orders_customer_id_foreign` (`customer_id`),
  KEY `orders_status_id_foreign` (`status_id`),
  KEY `orders_user_id_foreign` (`user_id`),
  KEY `orders_courier_id_foreign` (`courier_id`),
  CONSTRAINT `orders_courier_id_foreign` FOREIGN KEY (`courier_id`) REFERENCES `couriers` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orders_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `order_statuses` (`id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'ok01',1,1,1,2,'2026-06-10 08:16:30',0,0,'otw',NULL,'2026-06-10 01:16:30','2026-06-10 01:16:30'),(2,'ok002',3,3,1,NULL,'2026-06-10 09:49:49',6,14000,'aisjdxiaj',NULL,'2026-06-10 02:49:49','2026-06-10 02:49:49'),(3,'ok011',2,3,1,NULL,'2026-06-10 09:51:55',7,17500,'kurang 2rebu',NULL,'2026-06-10 02:51:55','2026-06-11 10:56:24'),(4,'ok03',4,3,1,NULL,'2026-06-11 10:14:43',2,0,'otw di anter\nNama kurir: Amri\nNomor telpon:0813\nBerat: 12kg\nTotal harga: 98k',NULL,'2026-06-11 03:14:43','2026-06-11 03:19:37'),(5,'OKL-20260611-001',5,5,1,NULL,'2026-06-11 13:10:31',6,14000,'keberatan ga sesuai timbangan',NULL,'2026-06-11 06:10:31','2026-06-11 06:10:31'),(6,'OKL-20260611-002',6,1,1,NULL,'2026-06-11 15:31:55',4,7000,'otw di jemput\nNama kurir: Amri\nNomor telpon:0813228292823\nBerat: 12kg\nTotal harga: 98k',NULL,'2026-06-11 08:31:55','2026-06-11 08:34:32'),(7,'OKL-20260611-003',7,1,1,NULL,'2026-06-11 17:53:26',12,35000,'otw di jemput\nNama kurir: Amri\nNomor telpon:0813228292823\nBerat: 12kg\nTotal harga: 98k',NULL,'2026-06-11 10:53:26','2026-06-11 10:53:26');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('13cx7cmB1tbhcdNg2qPBKZ8oT8Bvfym7RXjI7zRv',1,'180.249.217.77','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJpR0hGeFJzQ0llcGp4Q3lHTzFoUnNCbEhIa1dpUTVBWDZRd1ZabEFpIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wc3Atd2lsZXktZ3Jhcy1jb21tYW5kZXIudHJ5Y2xvdWRmbGFyZS5jb21cL2FwaVwvdHJhY2tcL09LTC0yMDI2MDYxMS0wMDIiLCJyb3V0ZSI6InRyYWNraW5nLmFwaSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sInVybCI6W10sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoxfQ==',1781201498),('2r6v4MXLJXI9gmPE0b0Ct1skLbcYeYo5YZ0cWLSh',NULL,'180.249.217.77','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36','eyJfdG9rZW4iOiJyNjhYSzhjZmZhRGc5cTVyakxNYTh4NXUyeFlWR1lQTWZ0TFc3OFBLIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wc3Atd2lsZXktZ3Jhcy1jb21tYW5kZXIudHJ5Y2xvdWRmbGFyZS5jb21cL2FwaVwvYmFubmVycyIsInJvdXRlIjoiYmFubmVycy5wdWJsaWMifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1781196463),('7ZI0OnXTdUisMkPGMofPR5yL5cQ2vInhgruPapTR',NULL,'127.0.0.1','curl/8.19.0','eyJfdG9rZW4iOiJERjJTbWxYWDlFWlBuMDZVZjBjbEcyckZBWXZKUEVRYTBqc1F4M2hRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ0cmFja2luZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781193926),('EvMwcb59jD2LL0GQSmtTE6fNWXB4MBORyQT503f2',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiJISDZOblhsN25VOXVRYlBuTUhBN3hmdGpEc1VtWWJWSmE5Rzl4WUNRIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ0cmFja2luZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781197152),('eZMYt1VnYBx0DGdzfXrZwYHGPyTnvEpBM0yFxj80',1,'180.249.217.77','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJBU2s4eFlVZWYzT2JtZjB5M3BjMDFveUxvTGQ2eTl1cmM5TkVpRzdkIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cHM6XC9cL3BzcC13aWxleS1ncmFzLWNvbW1hbmRlci50cnljbG91ZGZsYXJlLmNvbVwvYXBpXC90cmFja1wvb2swMTEiLCJyb3V0ZSI6InRyYWNraW5nLmFwaSJ9LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MX0=',1781201592),('fF9QTF9mbF4tW0pOzxxyRWjRRVyDclsgCZRRPeDL',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiJqcDhsd3l2aTVNNk5OY0pldWw2elhHV3ZNMXpHOWRVVFBzQUhxcXlDIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ0cmFja2luZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781194841),('FIapcsNXEuSiVtpq2ar2XjtEBfu83aCxOwOq7YH0',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiJWUHo1bll1bjM3ejYyTkxRN3VQNk5jUE1LcWdPUEVCVnpvT25mT1c5IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ0cmFja2luZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781198233),('k4nF1hnJLfmPENM8yXYnPFFJ5qxHjmKF6wdWPZNp',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiI5dzg0Y3E5WjRQVlRQTnZieHhVSkpocnVydzdtbjNzaXpvRnZDQ3FUIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvYWRtaW4iLCJyb3V0ZSI6ImFkbWluLmRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781197492),('kC2lzYNBbafi5kNXIe0Xys5YOZm6VH60RqMjB39z',NULL,'180.249.217.77','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0','eyJfdG9rZW4iOiJkR3VSeXRIdTJLZXB5OGk4T1ZOSkczNHRVZnhQQ1JaMlR4VzByMENQIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cHM6XC9cL3BzcC13aWxleS1ncmFzLWNvbW1hbmRlci50cnljbG91ZGZsYXJlLmNvbVwvYXBpXC9taXRyYSIsInJvdXRlIjoibWl0cmEucHVibGljIn19',1781195812),('nzpN21lPmMUNWFCS7LAOHOB9aEHnzh2YpImKtwjO',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiI4WkxwdWtvT0JwRlJCUWxGQzdmOEFqOXlNMUoyd3d3VTZxNFpTUlhyIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==',1781198598),('sKIknK0CICRjyHzzQzrOp221HnfaHL62zmwD8B3J',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiJ0alJXN0NTWVFFelJ1dmxTNWRmVHlHNm5sV0JDdnlvYzE3VFZUOTRrIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ0cmFja2luZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781198598),('UFQb2WElQQVbWBMEnppqhapSydlYdE6HGXn2MjNh',1,'103.149.34.123','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36 Edg/149.0.0.0','eyJfdG9rZW4iOiJKYmNJZXZvdGJ6VDlSN29FcHdrZ0x4QnJFcGJaQ2JKV2l0ano2THByIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cHM6XC9cL3BzcC13aWxleS1ncmFzLWNvbW1hbmRlci50cnljbG91ZGZsYXJlLmNvbVwvYWRtaW5cL3NldHRpbmdzXC9taXRyYSIsInJvdXRlIjoiYWRtaW4uc2V0dGluZ3MubWl0cmEifSwidXJsIjpbXSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjF9',1781195364),('vkju5ZiLKx8jKnpTLLkSLkjSXNnw5KFoqAdATiJy',NULL,'180.249.217.77','WhatsApp/2.2622.100 W','eyJfdG9rZW4iOiJ0dVBUcXFmbDJ1d3dNUHJ5aHA1aDN1MG5GZE5SVlc1aGpxTGZrdVFPIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wc3Atd2lsZXktZ3Jhcy1jb21tYW5kZXIudHJ5Y2xvdWRmbGFyZS5jb21cLz9yZXNpPU9LTC0yMDI2MDYxMS0wMDIiLCJyb3V0ZSI6InRyYWNraW5nLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1781199166),('WEQiXn0q73lwbcobH3glnMF1jF6w9tS977zT7v9a',NULL,'180.249.217.77','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJGMFhtNDFwQnZ6RExoYjd2WExQU0V5YjBESFNlVTJqdXNOM1JLeWpSIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wc3Atd2lsZXktZ3Jhcy1jb21tYW5kZXIudHJ5Y2xvdWRmbGFyZS5jb21cL2FwaVwvdHJhY2tcL09LTC0yMDI2MDYxMS0wMDIiLCJyb3V0ZSI6InRyYWNraW5nLmFwaSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781199332),('wGbQ8BaU0KvNY6YwPapf18nfxwOd1wt1G3GOwmLz',NULL,'180.249.217.77','WhatsApp/2.2620.102 W','eyJfdG9rZW4iOiJJVUs0SHlVdXRUaDdXd0dxRElDZVc0TDdoU2Nxb2l5NVpYS3FPMk9VIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wc3Atd2lsZXktZ3Jhcy1jb21tYW5kZXIudHJ5Y2xvdWRmbGFyZS5jb21cLz9yZXNpPU9LTC0yMDI2MDYxMS0wMDIiLCJyb3V0ZSI6InRyYWNraW5nLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=',1781199196),('xf06pMXIEPAaxqTIwekURXelPF6PFamV1Rkr2Njj',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiJNYXliSEs4S25vQmFveWsxZTZyVlBXSTBBRXJHVjE2MjRFWmpEWXgwIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FkbWluIn0sIl9wcmV2aW91cyI6eyJ1cmwiOiJodHRwOlwvXC8xMjcuMC4wLjE6ODAwMFwvYWRtaW4iLCJyb3V0ZSI6ImFkbWluLmRhc2hib2FyZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781194024),('YDUzBCDss27uXdDGgBoaK95wGafrXX8838Rs3veS',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiJzYUFySko3MlhyMjN4YUY0ZWYzNTYwRmpPNUVIQ3NjVExBTk5BZk5VIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ0cmFja2luZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781196693),('ZiWzjJWuLKQ8CUJeAHnzeVTmwerAC81t8M0iKnf0',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Microsoft Windows 10.0.26200; en-ID) PowerShell/7.5.5','eyJfdG9rZW4iOiJ3OTlXY0V0N0VTVjVaakI1NDBhTnRFWDd1aXViY0lvdnZOUlVCcFpSIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJ0cmFja2luZy5pbmRleCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1781196426);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'logo_path',NULL,'2026-06-11 09:04:46','2026-06-11 09:05:44'),(2,'favicon_path','branding/BwyMHaxxRtf3eWoGNcOHjApUKFQNxJDnSgVg9Z5m.png','2026-06-11 10:36:53','2026-06-11 10:36:53'),(3,'mitra_name','OKE Laundry','2026-06-11 10:38:49','2026-06-11 10:38:49'),(4,'mitra_address','Jl. Poin Mas, Mampang, Pancoran Mas, Kota Depok, Jawa Barat 16433','2026-06-11 10:38:49','2026-06-11 10:38:49'),(5,'mitra_phone','081387736881','2026-06-11 10:38:49','2026-06-11 10:39:49'),(6,'mitra_hours','Setiap hari, 08.00 - 18.00 WIB','2026-06-11 10:38:49','2026-06-11 10:38:49'),(7,'mitra_lat','-6.39778','2026-06-11 10:38:49','2026-06-11 10:38:49'),(8,'mitra_lng','106.79769','2026-06-11 10:38:49','2026-06-11 10:38:49'),(9,'mitra_cost_per_km','3500','2026-06-11 10:38:49','2026-06-11 10:38:49'),(10,'mitra_free_radius_km','2','2026-06-11 10:38:49','2026-06-11 10:38:49');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Rahman','rahman@okelaundry.com',NULL,'$2y$12$u3EKg3JZINmFupyZfNJqUOxnV0ONRQURGjqncqfv.qeyCml5Mw8UK','admin',NULL,'2026-06-07 09:36:56','2026-06-11 09:15:51');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'db_okelaundry'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-14 21:30:36
