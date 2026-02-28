/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.6.23-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: cnau
-- ------------------------------------------------------
-- Server version	10.6.23-MariaDB-0ubuntu0.22.04.1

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
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`roles`)),
  `status` tinyint(4) DEFAULT 1,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'admin','$2b$10$RAMnCLF8kF0yD9TtFSK.OOC0UOni0n3ToraKjmX.3F1gmEXmWUV2.','超级管理员','admin@cnau.local','[\"super\"]',1,NULL,'2026-02-26 03:57:47','2026-02-26 03:57:47');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `banners` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  `image` varchar(500) NOT NULL,
  `link_type` varchar(20) DEFAULT NULL,
  `link_value` varchar(500) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 100,
  `status` tinyint(4) DEFAULT 1,
  `click_count` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_sort_order` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
INSERT INTO `banners` VALUES (2,'欢迎使用华人帮','/storage/uploads/banners/banner1.jpg','','',10,1,0,NULL,NULL);
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_messages`
--

DROP TABLE IF EXISTS `chat_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_messages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `conversation_id` varchar(50) NOT NULL,
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `sender_id` bigint(20) unsigned NOT NULL,
  `sender_type` varchar(20) NOT NULL,
  `receiver_id` bigint(20) unsigned NOT NULL,
  `receiver_type` varchar(20) NOT NULL,
  `message_type` varchar(20) DEFAULT 'text',
  `content` text NOT NULL,
  `is_read` tinyint(4) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_conversation_id` (`conversation_id`),
  KEY `idx_sender_id` (`sender_id`),
  KEY `idx_receiver_id` (`receiver_id`),
  KEY `idx_is_read` (`is_read`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_messages`
--

LOCK TABLES `chat_messages` WRITE;
/*!40000 ALTER TABLE `chat_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `chat_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_logs`
--

DROP TABLE IF EXISTS `email_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `recipient` varchar(200) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `provider` varchar(50) DEFAULT 'smtp',
  `success` tinyint(4) DEFAULT 0,
  `error` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_recipient` (`recipient`),
  KEY `idx_success` (`success`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_logs`
--

LOCK TABLES `email_logs` WRITE;
/*!40000 ALTER TABLE `email_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorites`
--

DROP TABLE IF EXISTS `favorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorites` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `master_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_master` (`user_id`,`master_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_master_id` (`master_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorites`
--

LOCK TABLES `favorites` WRITE;
/*!40000 ALTER TABLE `favorites` DISABLE KEYS */;
/*!40000 ALTER TABLE `favorites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_cases`
--

DROP TABLE IF EXISTS `master_cases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_cases` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `master_id` bigint(20) unsigned NOT NULL,
  `service_type_id` bigint(20) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `view_count` int(11) DEFAULT 0,
  `status` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_master_id` (`master_id`),
  KEY `idx_status` (`status`),
  CONSTRAINT `fk_mc_master` FOREIGN KEY (`master_id`) REFERENCES `masters` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_cases`
--

LOCK TABLES `master_cases` WRITE;
/*!40000 ALTER TABLE `master_cases` DISABLE KEYS */;
INSERT INTO `master_cases` VALUES (1,1,7,'墨尔本CBD办公室搬家','成功完成CBD办公楼搬迁，20个工位全部安全搬运','',0,1,NULL,NULL),(2,1,8,'别墅深度清洁','300平米别墅开荒保洁，业主非常满意','',0,1,NULL,NULL),(3,2,18,'发 二姨太','一台二阿','/storage/uploads/cases/b77c4e9ea09350cf52129d58.jpeg',0,1,'2026-02-26 09:15:35','2026-02-26 09:24:58'),(4,2,18,'未确认发','请问','/storage/uploads/cases/d42e05d9b5f6ac9c8a1a1899.png',0,1,'2026-02-26 09:22:32','2026-02-26 09:24:45');
/*!40000 ALTER TABLE `master_cases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_packages`
--

DROP TABLE IF EXISTS `master_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_packages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `master_id` bigint(20) unsigned NOT NULL,
  `service_type_id` bigint(20) unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `original_price` decimal(10,2) DEFAULT NULL,
  `duration_hours` int(11) DEFAULT NULL,
  `images` longtext DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_master_id` (`master_id`),
  CONSTRAINT `fk_mp_master` FOREIGN KEY (`master_id`) REFERENCES `masters` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_packages`
--

LOCK TABLES `master_packages` WRITE;
/*!40000 ALTER TABLE `master_packages` DISABLE KEYS */;
INSERT INTO `master_packages` VALUES (1,1,7,'居民搬家套餐','小型货车+2名搬运工，2小时内',150.00,200.00,2,NULL,1,NULL,NULL),(2,1,8,'日常保洁套餐','2小时日常保洁，赠送厨房清洁',80.00,100.00,2,NULL,1,NULL,NULL),(3,2,18,'CENSER PTY LTD','为台湾我',66.00,NULL,NULL,NULL,1,'2026-02-26 09:16:15','2026-02-26 09:16:15'),(4,2,18,'ZHONGKUI XU','哇 玩 5玩',109.00,NULL,NULL,'/storage/uploads/packages/30dcd95218673c85915637b5.jpeg',1,'2026-02-26 09:17:00','2026-02-26 09:47:35');
/*!40000 ALTER TABLE `master_packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `master_recommends`
--

DROP TABLE IF EXISTS `master_recommends`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `master_recommends` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `master_id` bigint(20) unsigned NOT NULL,
  `position_id` bigint(20) unsigned NOT NULL,
  `position_code` varchar(50) NOT NULL,
  `order_no` varchar(30) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `payment_status` varchar(20) DEFAULT 'pending',
  `stripe_payment_intent` varchar(100) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_no` (`order_no`),
  KEY `fk_mr_pos` (`position_id`),
  KEY `idx_master_id` (`master_id`),
  KEY `idx_position_code` (`position_code`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_mr_master` FOREIGN KEY (`master_id`) REFERENCES `masters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_mr_pos` FOREIGN KEY (`position_id`) REFERENCES `recommended_positions` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `master_recommends`
--

LOCK TABLES `master_recommends` WRITE;
/*!40000 ALTER TABLE `master_recommends` DISABLE KEYS */;
/*!40000 ALTER TABLE `master_recommends` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `masters`
--

DROP TABLE IF EXISTS `masters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `masters` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `master_no` varchar(20) NOT NULL,
  `nickname` varchar(50) NOT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `wechat` varchar(100) DEFAULT NULL,
  `display_phone` varchar(20) DEFAULT NULL,
  `real_name` varchar(50) DEFAULT NULL,
  `abn` varchar(20) DEFAULT NULL,
  `stripe_account_id` varchar(100) DEFAULT NULL,
  `verify_status` tinyint(4) DEFAULT 0,
  `verify_remark` varchar(500) DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `service_city` varchar(50) DEFAULT 'melbourne',
  `service_area` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`service_area`)),
  `service_types` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`service_types`)),
  `service_description` text DEFAULT NULL,
  `price_range_start` decimal(10,2) DEFAULT NULL,
  `price_range_end` decimal(10,2) DEFAULT NULL,
  `total_orders` int(11) DEFAULT 0,
  `total_rating` decimal(3,2) DEFAULT 5.00,
  `total_reviews` int(11) DEFAULT 0,
  `is_recommended` tinyint(4) DEFAULT 0,
  `recommended_started_at` timestamp NULL DEFAULT NULL,
  `recommended_expires_at` timestamp NULL DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `is_online` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `master_no` (`master_no`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`),
  KEY `idx_is_recommended` (`is_recommended`),
  KEY `idx_total_rating` (`total_rating`),
  CONSTRAINT `fk_masters_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `masters`
--

LOCK TABLES `masters` WRITE;
/*!40000 ALTER TABLE `masters` DISABLE KEYS */;
INSERT INTO `masters` VALUES (1,2,'M24022410001','阿明师傅',NULL,NULL,'','',NULL,NULL,NULL,1,NULL,NULL,'melbourne',NULL,'[7,8,9]',NULL,NULL,NULL,86,4.95,12,1,'2026-02-26 00:00:00','2026-04-01 23:59:59',1,1,'2026-02-26 03:57:47','2026-02-26 23:16:15'),(2,3,'M26022614945','雪狼',NULL,'和你分开 围殴即可阿；护额哈哈而无法阿二分为','tido521','0401976555',NULL,NULL,NULL,1,NULL,NULL,'melbourne',NULL,'[18]',NULL,NULL,NULL,0,5.00,0,1,NULL,'2026-03-05 11:47:16',1,1,'2026-02-26 04:26:50','2026-02-26 11:47:16'),(3,5,'M26022760542','测试师傅',NULL,'测试简介','wechat123','0499999999',NULL,NULL,NULL,1,NULL,NULL,'sydney',NULL,'[\"7\",\"8\"]',NULL,NULL,NULL,0,5.00,0,1,NULL,'2026-03-29 00:00:00',1,1,'2026-02-26 23:04:16','2026-02-26 23:04:16');
/*!40000 ALTER TABLE `masters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `recipient_type` varchar(20) NOT NULL,
  `recipient_id` bigint(20) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `link` varchar(500) DEFAULT NULL,
  `is_read` tinyint(4) DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_recipient` (`recipient_type`,`recipient_id`),
  KEY `idx_is_read` (`is_read`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,'master',2,'新订单提醒','你有新订单：#CNAU202602262012357963，请尽快处理。/master/orders/1','/master/orders/1',1,'2026-02-26 11:31:26',NULL,'2026-02-26 09:12:35'),(2,'user',4,'下单成功','你的订单已提交：#CNAU202602262012357963。/user/orders/1','/user/orders/1',1,'2026-02-26 11:31:44',NULL,'2026-02-26 09:12:35'),(3,'user',4,'服务已完成','师傅已标记完成：订单#CNAU202602262012357963。请进入订单选择支付方式。','/user/orders/1',1,'2026-02-26 11:31:44',NULL,'2026-02-26 09:13:02'),(4,'master',2,'用户已选择支付方式','订单#CNAU202602262012357963，用户选择：面交现金。','/master/orders/1',1,'2026-02-26 11:31:26',NULL,'2026-02-26 09:13:14'),(5,'user',4,'已确认面交收款','订单#CNAU202602262012357963 支付成功。/user/orders/1','/user/orders/1',1,'2026-02-26 11:31:44',NULL,'2026-02-26 09:13:22'),(6,'master',2,'新订单提醒','你有新订单：#CNAU202602262049449891，请尽快处理。/master/orders/2','/master/orders/2',1,'2026-02-26 11:31:26',NULL,'2026-02-26 09:49:44'),(7,'user',4,'下单成功','你的订单已提交：#CNAU202602262049449891。/user/orders/2','/user/orders/2',1,'2026-02-26 11:31:44',NULL,'2026-02-26 09:49:44'),(8,'master',2,'新订单提醒','你有新订单：#CNAU202602262108102606，请尽快处理。/master/orders/3','/master/orders/3',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:08:10'),(9,'user',4,'下单成功','你的订单已提交：#CNAU202602262108102606。/user/orders/3','/user/orders/3',1,'2026-02-26 11:31:44',NULL,'2026-02-26 10:08:10'),(10,'master',2,'新订单提醒','你有新订单：#CNAU202602262116334545，请尽快处理。/master/orders/4','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:16:33'),(11,'user',4,'下单成功','你的订单已提交：#CNAU202602262116334545。/user/orders/4','/user/orders/4',1,'2026-02-26 11:31:44',NULL,'2026-02-26 10:16:33'),(12,'user',4,'服务已完成','师傅已标记完成：订单#CNAU202602262116334545。请进入订单选择支付方式。','/user/orders/4',1,'2026-02-26 11:31:44',NULL,'2026-02-26 10:17:15'),(13,'master',2,'用户已选择支付方式','订单#CNAU202602262116334545，用户选择：线上支付。','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:19:54'),(14,'master',2,'用户已选择支付方式','订单#CNAU202602262116334545，用户选择：面交现金。','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:20:12'),(15,'master',2,'用户已选择支付方式','订单#CNAU202602262116334545，用户选择：面交现金。','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:20:17'),(16,'master',2,'用户已选择支付方式','订单#CNAU202602262116334545，用户选择：线上支付。','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:20:22'),(17,'master',2,'用户已选择支付方式','订单#CNAU202602262116334545，用户选择：面交现金。','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:21:37'),(18,'master',2,'用户已选择支付方式','订单#CNAU202602262116334545，用户选择：面交现金。','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:21:43'),(19,'master',2,'用户已选择支付方式','订单#CNAU202602262116334545，用户选择：面交现金。','/master/orders/4',1,'2026-02-26 11:31:26',NULL,'2026-02-26 10:22:00'),(20,'user',4,'已确认面交收款','订单#CNAU202602262116334545 支付成功。/user/orders/4','/user/orders/4',1,'2026-02-26 11:31:44',NULL,'2026-02-26 10:22:19'),(21,'master',2,'新订单提醒','你有新订单：#CNAU202602262205247034，请尽快处理。/master/orders/5','/master/orders/5',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:05:24'),(22,'user',4,'下单成功','你的订单已提交：#CNAU202602262205247034。/user/orders/5','/user/orders/5',1,'2026-02-26 11:31:44',NULL,'2026-02-26 11:05:24'),(23,'master',2,'新订单提醒','你有新订单：#CNAU202602262206251764，请尽快处理。/master/orders/6','/master/orders/6',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:06:25'),(24,'user',4,'下单成功','你的订单已提交：#CNAU202602262206251764。/user/orders/6','/user/orders/6',1,'2026-02-26 11:31:44',NULL,'2026-02-26 11:06:25'),(25,'master',2,'新订单提醒','你有新订单：#CNAU202602262209502469，请尽快处理。/master/orders/7','/master/orders/7',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:09:50'),(26,'user',4,'下单成功','你的订单已提交：#CNAU202602262209502469。/user/orders/7','/user/orders/7',1,'2026-02-26 11:31:44',NULL,'2026-02-26 11:09:50'),(27,'master',2,'新订单提醒','你有新订单：#CNAU202602262215515588，请尽快处理。/master/orders/8','/master/orders/8',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:15:51'),(28,'user',4,'下单成功','你的订单已提交：#CNAU202602262215515588。/user/orders/8','/user/orders/8',1,'2026-02-26 11:31:44',NULL,'2026-02-26 11:15:51'),(29,'user',4,'服务已完成','师傅已标记完成：订单#CNAU202602262215515588。请进入订单选择支付方式。','/user/orders/8',1,'2026-02-26 11:31:44',NULL,'2026-02-26 11:26:44'),(30,'master',2,'用户已选择支付方式','订单#CNAU202602262215515588，用户选择：线上支付。','/master/orders/8',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:26:52'),(31,'master',2,'用户已选择支付方式','订单#CNAU202602262215515588，用户选择：面交现金。','/master/orders/8',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:30:02'),(32,'master',2,'用户已选择支付方式','订单#CNAU202602262215515588，用户选择：线上支付。','/master/orders/8',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:30:10'),(33,'master',2,'用户已选择支付方式','订单#CNAU202602262215515588，用户选择：面交现金。','/master/orders/8',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:30:27'),(34,'master',2,'用户已选择支付方式','订单#CNAU202602262215515588，用户选择：面交现金。','/master/orders/8',1,'2026-02-26 11:31:26',NULL,'2026-02-26 11:30:31'),(35,'user',4,'已确认面交收款','订单#CNAU202602262215515588 支付成功。/user/orders/8','/user/orders/8',1,'2026-02-26 11:31:44',NULL,'2026-02-26 11:30:54');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `operation_logs`
--

DROP TABLE IF EXISTS `operation_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `operation_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `user_type` varchar(20) DEFAULT NULL,
  `module` varchar(50) NOT NULL,
  `action` varchar(50) NOT NULL,
  `target_type` varchar(50) DEFAULT NULL,
  `target_id` bigint(20) unsigned DEFAULT NULL,
  `description` text DEFAULT NULL,
  `request_ip` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_module` (`module`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=183 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `operation_logs`
--

LOCK TABLES `operation_logs` WRITE;
/*!40000 ALTER TABLE `operation_logs` DISABLE KEYS */;
INSERT INTO `operation_logs` VALUES (1,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:00:55'),(2,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:01:03'),(3,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:01:38'),(4,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:01:57'),(5,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:02:10'),(6,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:02:14'),(7,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.149','2026-02-26 15:03:56'),(8,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:06:17'),(9,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:06:22'),(10,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:06:29'),(11,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:06:34'),(12,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:07:04'),(13,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:07:31'),(14,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.149','2026-02-26 15:08:29'),(15,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:09:30'),(16,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 15:12:30'),(17,1,'admin','user','toggle','user',2,'toggle user status 0','116.91.221.149','2026-02-26 15:19:24'),(18,1,'admin','user','toggle','user',2,'toggle user status 1','116.91.221.149','2026-02-26 15:19:26'),(19,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 15:21:06'),(20,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 15:21:11'),(21,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 15:21:33'),(22,2,'master','auth','register','master',2,'master register','116.91.221.149','2026-02-26 15:26:50'),(23,1,'admin','auth','logout',NULL,NULL,'admin logout','116.91.221.149','2026-02-26 15:46:19'),(24,4,'user','auth','register',NULL,NULL,'user register','116.91.221.149','2026-02-26 15:48:02'),(25,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.149','2026-02-26 15:48:25'),(26,4,'user','auth','logout',NULL,NULL,'user logout','116.91.221.149','2026-02-26 15:50:05'),(27,3,'user','auth','login',NULL,NULL,'user login','116.91.221.149','2026-02-26 15:50:20'),(28,1,'master','auth','logout',NULL,NULL,'master logout','127.0.0.1','2026-02-26 15:52:16'),(29,1,'user','auth','login',NULL,NULL,'user login','127.0.0.1','2026-02-26 17:38:45'),(30,1,'admin','auth','login',NULL,NULL,'admin login','120.21.117.2','2026-02-26 18:01:52'),(31,2,'master','auth','login',NULL,NULL,'master login','116.91.221.149','2026-02-26 20:06:17'),(32,4,'user','auth','login',NULL,NULL,'user login','116.91.221.149','2026-02-26 20:12:15'),(33,4,'user','order','create','order',1,'create order','116.91.221.149','2026-02-26 20:12:35'),(34,2,'master','order','accept','order',1,'accept','116.91.221.149','2026-02-26 20:12:46'),(35,2,'master','order','complete','order',1,'complete','116.91.221.149','2026-02-26 20:13:02'),(36,4,'user','payment','select','order',1,'select payment offline','116.91.221.149','2026-02-26 20:13:14'),(37,2,'master','payment','confirm_offline','order',1,'confirm offline cash','116.91.221.149','2026-02-26 20:13:22'),(38,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:18:13'),(39,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:18:19'),(40,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:18:29'),(41,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:18:58'),(42,2,'master','auth','logout',NULL,NULL,'master logout','116.91.221.149','2026-02-26 20:19:12'),(43,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:19:43'),(44,2,'master','auth','login',NULL,NULL,'master login','116.91.221.149','2026-02-26 20:20:41'),(45,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:35:11'),(46,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:35:27'),(47,4,'user','order','create','order',2,'create order','116.91.221.149','2026-02-26 20:49:44'),(48,2,'master','order','reject','order',2,'reject','116.91.221.149','2026-02-26 20:50:04'),(49,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:53:56'),(50,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:54:56'),(51,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:57:03'),(52,1,'master','auth','login',NULL,NULL,'master login','127.0.0.1','2026-02-26 20:58:00'),(53,4,'user','order','create','order',3,'create order','116.91.221.149','2026-02-26 21:08:10'),(54,4,'user','order','create','order',4,'create order','116.91.221.149','2026-02-26 21:16:33'),(55,2,'master','order','accept','order',4,'accept','116.91.221.149','2026-02-26 21:17:10'),(56,2,'master','order','complete','order',4,'complete','116.91.221.149','2026-02-26 21:17:15'),(57,4,'user','payment','select','order',4,'select payment online','116.91.221.149','2026-02-26 21:19:54'),(58,4,'user','payment','select','order',4,'select payment offline','116.91.221.149','2026-02-26 21:20:12'),(59,4,'user','payment','select','order',4,'select payment offline','116.91.221.149','2026-02-26 21:20:17'),(60,4,'user','payment','select','order',4,'select payment online','116.91.221.149','2026-02-26 21:20:22'),(61,4,'user','payment','select','order',4,'select payment offline','116.91.221.149','2026-02-26 21:21:37'),(62,4,'user','payment','select','order',4,'select payment offline','116.91.221.149','2026-02-26 21:21:43'),(63,4,'user','payment','select','order',4,'select payment offline','116.91.221.149','2026-02-26 21:22:00'),(64,2,'master','payment','confirm_offline','order',4,'confirm offline cash','116.91.221.149','2026-02-26 21:22:19'),(65,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.149','2026-02-26 21:23:12'),(66,1,'admin','user','toggle','user',1,'toggle user status 0','116.91.221.149','2026-02-26 21:33:17'),(67,1,'admin','user','toggle','user',1,'toggle user status 1','116.91.221.149','2026-02-26 21:33:18'),(68,4,'user','order','create','order',5,'create order','116.91.221.149','2026-02-26 22:05:24'),(69,4,'user','order','create','order',6,'create order','116.91.221.149','2026-02-26 22:06:25'),(70,4,'user','order','create','order',7,'create order','116.91.221.149','2026-02-26 22:09:50'),(71,2,'master','auth','login',NULL,NULL,'master login','116.91.221.149','2026-02-26 22:13:45'),(72,4,'user','order','create','order',8,'create order','116.91.221.149','2026-02-26 22:15:51'),(73,2,'master','order','accept','order',8,'accept','116.91.221.149','2026-02-26 22:21:39'),(74,2,'master','order','complete','order',8,'complete','116.91.221.149','2026-02-26 22:26:44'),(75,4,'user','payment','select','order',8,'select payment online','116.91.221.149','2026-02-26 22:26:52'),(76,4,'user','payment','select','order',8,'select payment offline','116.91.221.149','2026-02-26 22:30:02'),(77,4,'user','payment','select','order',8,'select payment online','116.91.221.149','2026-02-26 22:30:10'),(78,4,'user','payment','select','order',8,'select payment offline','116.91.221.149','2026-02-26 22:30:27'),(79,4,'user','payment','select','order',8,'select payment offline','116.91.221.149','2026-02-26 22:30:31'),(80,2,'master','payment','confirm_offline','order',8,'confirm offline cash','116.91.221.149','2026-02-26 22:30:54'),(81,1,'admin','master','toggle','master',2,'toggle master status 0','116.91.221.149','2026-02-26 22:46:59'),(82,1,'admin','master','toggle','master',2,'toggle master status 1','116.91.221.149','2026-02-26 22:47:02'),(83,1,'admin','master','recommend','master',2,'recommend days 7','116.91.221.149','2026-02-26 22:47:16'),(84,2,'master','auth','login',NULL,NULL,'master login','116.91.221.149','2026-02-26 23:40:40'),(85,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 23:47:26'),(86,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 23:49:57'),(87,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 23:50:03'),(88,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.149','2026-02-26 23:50:45'),(89,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 23:51:15'),(90,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 23:51:57'),(91,1,'admin','auth','login',NULL,NULL,'admin login','127.0.0.1','2026-02-26 23:52:11'),(92,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-26 23:54:18'),(93,1,'admin','master','update','master',1,'update master','116.91.221.149','2026-02-26 23:54:24'),(94,1,'admin','master','update','master',1,'update master','116.91.221.149','2026-02-26 23:54:27'),(95,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-26 23:55:34'),(96,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-26 23:59:38'),(97,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:03:51'),(98,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:04:45'),(99,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:07:03'),(100,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:07:32'),(101,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:07:47'),(102,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:08:21'),(103,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:08:59'),(104,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:09:21'),(105,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:09:40'),(106,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:09:56'),(107,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:10:26'),(108,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:10:40'),(109,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:11:15'),(110,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:11:42'),(111,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:11:49'),(112,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:11:57'),(113,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:12:13'),(114,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:13:13'),(115,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:13:24'),(116,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:13:46'),(117,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:14:00'),(118,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:14:40'),(119,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:14:56'),(120,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:15:33'),(121,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:21:55'),(122,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:24:43'),(123,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:24:59'),(124,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:25:19'),(125,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:25:30'),(126,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:26:37'),(127,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:26:54'),(128,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:29:26'),(129,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:29:39'),(130,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:29:59'),(131,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:31:07'),(132,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:31:44'),(133,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:31:59'),(134,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:32:47'),(135,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:33:09'),(136,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:43:35'),(137,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:43:42'),(138,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:43:47'),(139,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:44:06'),(140,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:44:12'),(141,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:44:43'),(142,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:45:01'),(143,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:45:33'),(144,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:45:49'),(145,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:46:57'),(146,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:47:05'),(147,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 00:47:36'),(148,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.149','2026-02-27 00:47:53'),(149,1,'admin','auth','login',NULL,NULL,'admin login','120.21.91.130','2026-02-27 08:32:23'),(150,1,'admin','auth','login',NULL,NULL,'admin login','120.21.91.130','2026-02-27 08:32:53'),(151,1,'admin','auth','login',NULL,NULL,'admin login','120.21.91.130','2026-02-27 08:33:06'),(152,1,'master','auth','login',NULL,NULL,'master login','156.238.240.234','2026-02-27 08:50:26'),(153,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 08:50:37'),(154,4,'user','auth','login',NULL,NULL,'user login','116.91.221.92','2026-02-27 09:10:03'),(155,2,'master','auth','login',NULL,NULL,'master login','116.91.221.92','2026-02-27 09:10:14'),(156,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.92','2026-02-27 09:10:20'),(157,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:14:29'),(158,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:15:30'),(159,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:15:45'),(160,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:15:54'),(161,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:15:58'),(162,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:16:04'),(163,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:16:20'),(164,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:16:28'),(165,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:16:44'),(166,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:16:56'),(167,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:17:11'),(168,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:17:15'),(169,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:17:22'),(170,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:17:30'),(171,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:17:36'),(172,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:17:44'),(173,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:18:05'),(174,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:18:11'),(175,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:18:19'),(176,1,'admin','auth','login',NULL,NULL,'admin login','116.91.221.92','2026-02-27 09:35:29'),(177,2,'master','auth','login',NULL,NULL,'master login','116.91.221.92','2026-02-27 09:50:51'),(178,1,'admin','auth','login',NULL,NULL,'admin login','156.238.240.234','2026-02-27 09:59:35'),(179,2,'master','auth','logout',NULL,NULL,'master logout','116.91.221.92','2026-02-27 11:12:38'),(180,1,'admin','auth','logout',NULL,NULL,'admin logout','116.91.221.92','2026-02-27 11:17:45'),(181,4,'user','auth','login',NULL,NULL,'user login','116.91.221.92','2026-02-27 11:21:42'),(182,2,'master','auth','login',NULL,NULL,'master login','116.91.221.92','2026-02-27 11:21:51');
/*!40000 ALTER TABLE `operation_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_no` varchar(30) NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `master_id` bigint(20) unsigned NOT NULL,
  `service_type_id` bigint(20) unsigned NOT NULL,
  `customer_name` varchar(50) NOT NULL,
  `customer_phone` varchar(20) NOT NULL,
  `service_address` varchar(500) NOT NULL,
  `appointment_date` date DEFAULT NULL,
  `appointment_time` time DEFAULT NULL,
  `service_description` text DEFAULT NULL,
  `service_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`service_images`)),
  `quoted_price` decimal(10,2) DEFAULT NULL,
  `platform_fee` decimal(10,2) DEFAULT 0.00,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `reject_reason` text DEFAULT NULL,
  `rejected_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `completed_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`completed_images`)),
  `payment_type` varchar(20) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT 'unpaid',
  `payment_method` varchar(20) DEFAULT NULL,
  `payment_no` varchar(100) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `offline_paid_at` timestamp NULL DEFAULT NULL,
  `master_confirmed_at` timestamp NULL DEFAULT NULL,
  `rating` tinyint(4) DEFAULT NULL,
  `review_text` text DEFAULT NULL,
  `review_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`review_images`)),
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reply_text` text DEFAULT NULL,
  `replied_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_no` (`order_no`),
  KEY `fk_orders_user` (`user_id`),
  KEY `fk_orders_master` (`master_id`),
  KEY `fk_orders_service` (`service_type_id`),
  KEY `idx_order_no` (`order_no`),
  KEY `idx_status` (`status`),
  KEY `idx_payment_status` (`payment_status`),
  KEY `idx_created_at` (`created_at`),
  CONSTRAINT `fk_orders_master` FOREIGN KEY (`master_id`) REFERENCES `masters` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_orders_service` FOREIGN KEY (`service_type_id`) REFERENCES `service_types` (`id`),
  CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'CNAU202602262012357963',4,2,18,'xu feng xu','+61432159169','38 Howard Avenue',NULL,NULL,NULL,NULL,NULL,0.00,'pending_review',NULL,NULL,'2026-02-26 09:13:02',NULL,'offline','offline_paid','cash',NULL,NULL,'2026-02-26 09:13:22','2026-02-26 09:13:22',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 09:12:35','2026-02-26 09:13:22'),(2,'CNAU202602262049449891',4,2,7,'而我却发阿阿','+61432159169','38 Howard Avenue','2026-02-28','01:49:00','而渴望激情兼容’七五九二看‘零七五九二七五九二七二六为了科技人文',NULL,NULL,0.00,'rejected','师傅拒单(演示)','2026-02-26 09:50:04',NULL,NULL,NULL,'unpaid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 09:49:44','2026-02-26 09:50:04'),(3,'CNAU202602262108102606',4,2,18,'xu feng xu','+61432159169','38 Howard Avenue',NULL,NULL,NULL,NULL,NULL,0.00,'pending',NULL,NULL,NULL,NULL,NULL,'unpaid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 10:08:10','2026-02-26 10:08:10'),(4,'CNAU202602262116334545',4,2,18,'xu feng xu','+61432159169','38 Howard Avenue 热哦就看个人价格确认','2026-02-28','21:19:00','我去二分全额付',NULL,NULL,0.00,'pending_review',NULL,NULL,'2026-02-26 10:17:15',NULL,'offline','offline_paid','cash',NULL,NULL,'2026-02-26 10:22:19','2026-02-26 10:22:19',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 10:16:33','2026-02-26 10:22:19'),(5,'CNAU202602262205247034',4,2,18,'CENSER PTY LTD','+61401976555','Unit M1啊是官方',NULL,NULL,'狼阿卡 啊可爱啊饿啊啊卡啊让人日俄日',NULL,NULL,0.00,'pending',NULL,NULL,NULL,NULL,NULL,'unpaid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 11:05:24','2026-02-26 11:05:24'),(6,'CNAU202602262206251764',4,2,18,'请问','+61432159169','38 Howard Avenue',NULL,NULL,'有条件而已太湖就',NULL,NULL,0.00,'pending',NULL,NULL,NULL,NULL,NULL,'unpaid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 11:06:25','2026-02-26 11:06:25'),(7,'CNAU202602262209502469',4,2,18,'ZHONGKUI XU','+61401976555','38 HOWARD AVE',NULL,NULL,'的事告诉对方干啥','[\"\\/storage\\/uploads\\/orders\\/图片_20240828090334.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090339.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090343.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090348.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090353.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240901091105.jpg\"]',NULL,0.00,'pending',NULL,NULL,NULL,NULL,NULL,'unpaid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 11:09:50','2026-02-26 11:09:50'),(8,'CNAU202602262215515588',4,2,18,'ZHONGKUI XU','+61401976555','38 HOWARD AVE',NULL,NULL,'的风格和大风和法规和','[\"\\/storage\\/uploads\\/orders\\/图片_20240828090328.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090334.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090339.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090343.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090348.jpg\",\"\\/storage\\/uploads\\/orders\\/图片_20240828090353.jpg\"]',NULL,0.00,'pending_review',NULL,NULL,'2026-02-26 11:26:44',NULL,'offline','offline_paid','cash',NULL,NULL,'2026-02-26 11:30:54','2026-02-26 11:30:54',NULL,NULL,NULL,NULL,NULL,NULL,'2026-02-26 11:15:51','2026-02-26 11:30:54');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `token` varchar(100) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_token` (`token`),
  KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `payment_no` varchar(50) NOT NULL,
  `order_no` varchar(30) NOT NULL,
  `order_type` varchar(20) NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(3) DEFAULT 'aud',
  `payment_method` varchar(20) NOT NULL,
  `stripe_payment_intent_id` varchar(100) DEFAULT NULL,
  `stripe_charge_id` varchar(100) DEFAULT NULL,
  `stripe_customer_id` varchar(100) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `paid_at` timestamp NULL DEFAULT NULL,
  `failed_at` timestamp NULL DEFAULT NULL,
  `failed_reason` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payment_no` (`payment_no`),
  KEY `idx_order_no` (`order_no`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'PAY202602262013229410','CNAU202602262012357963','order',4,0.00,'aud','cash',NULL,NULL,NULL,'paid','2026-02-26 09:13:22',NULL,NULL,'2026-02-26 09:13:22','2026-02-26 09:13:22'),(2,'PAY202602262122196405','CNAU202602262116334545','order',4,0.00,'aud','cash',NULL,NULL,NULL,'paid','2026-02-26 10:22:19',NULL,NULL,'2026-02-26 10:22:19','2026-02-26 10:22:19'),(3,'PAY202602262230544044','CNAU202602262215515588','order',4,0.00,'aud','cash',NULL,NULL,NULL,'paid','2026-02-26 11:30:54',NULL,NULL,'2026-02-26 11:30:54','2026-02-26 11:30:54');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recommended_positions`
--

DROP TABLE IF EXISTS `recommended_positions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `recommended_positions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(20) NOT NULL,
  `type_id` bigint(20) unsigned DEFAULT NULL,
  `max_count` tinyint(4) DEFAULT 1,
  `price_monthly` decimal(10,2) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `idx_code` (`code`),
  KEY `idx_type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recommended_positions`
--

LOCK TABLES `recommended_positions` WRITE;
/*!40000 ALTER TABLE `recommended_positions` DISABLE KEYS */;
INSERT INTO `recommended_positions` VALUES (8,'home_top','首页推荐','home',NULL,3,199.00,'首页顶部推荐位',1,NULL,'2026-02-26 12:04:07'),(9,'industry_moving','行业-搬家推荐','industry',7,5,99.00,'搬家货运行业推荐位',1,NULL,NULL),(10,'industry_cleaning','行业-家政清洁推荐','industry',8,5,99.00,'家政清洁行业推荐位',1,NULL,NULL),(11,'industry_gardening','行业-园艺绿化推荐','industry',9,5,99.00,'园艺绿化行业推荐位',1,NULL,NULL),(12,'industry_roofing','行业-屋顶维修推荐','industry',10,5,99.00,'屋顶维修行业推荐位',1,NULL,NULL),(13,'industry_plumbing','行业-水管电工推荐','industry',11,5,99.00,'水管电工行业推荐位',1,NULL,NULL),(14,'industry_appliance','行业-家电维修推荐','industry',12,5,99.00,'家电维修行业推荐位',1,NULL,NULL),(15,'industry_security','行业-安防监控推荐','industry',13,5,99.00,'安防监控行业推荐位',1,NULL,NULL),(16,'industry_construction','行业-建筑家装推荐','industry',14,5,99.00,'建筑家装行业推荐位',1,NULL,NULL),(17,'industry_storage','行业-寄存转运推荐','industry',15,5,9.00,'寄存转运行业推荐位',1,NULL,'2026-02-26 12:05:40'),(18,'industry_airport','行业-机场接送推荐','industry',16,5,9.00,'机场接送行业推荐位',1,NULL,'2026-02-26 12:05:30'),(19,'industry_auto','行业-汽修保养推荐','industry',17,5,9.00,'汽修保养行业推荐位',1,NULL,'2026-02-26 12:05:19'),(20,'industry_it','行业-IT服务推荐','industry',18,5,9.00,'IT服务行业推荐位',1,NULL,'2026-02-26 12:05:03'),(21,'industry_painting','行业-刷漆补修推荐','industry',9,5,9.00,'刷漆补修行业推荐位',1,NULL,'2026-02-26 12:04:53'),(22,'industry_pet','行业-宠物服务推荐','industry',20,5,9.00,'宠物服务行业推荐位',1,NULL,'2026-02-26 12:04:30');
/*!40000 ALTER TABLE `recommended_positions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_types`
--

DROP TABLE IF EXISTS `service_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_types` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) unsigned DEFAULT 0,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT 100,
  `is_home` tinyint(4) DEFAULT 0,
  `seo_title` varchar(200) DEFAULT NULL,
  `seo_keywords` varchar(500) DEFAULT NULL,
  `seo_description` text DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_slug` (`slug`),
  KEY `idx_is_home` (`is_home`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_types`
--

LOCK TABLES `service_types` WRITE;
/*!40000 ALTER TABLE `service_types` DISABLE KEYS */;
INSERT INTO `service_types` VALUES (7,0,'搬家货运','moving','fa-truck','专业搬家货运服务',1,1,'墨尔本搬家货运服务','墨尔本搬家,货运,搬运','提供墨尔本地区专业搬家货运服务',1,NULL,'2026-02-26 22:18:19'),(8,0,'家政清洁','cleaning','fa-broom','日常清洁深度清洁',2,1,NULL,NULL,NULL,1,NULL,NULL),(9,0,'园艺绿化','gardening','fa-tree','园林设计绿化维护',3,1,NULL,NULL,NULL,1,NULL,NULL),(10,0,'屋顶维修','roofing','fa-home','屋顶防水补漏维修',4,1,NULL,NULL,NULL,1,NULL,NULL),(11,0,'水管电工','plumbing','fa-wrench','水管维修电路安装',5,1,NULL,NULL,NULL,1,NULL,NULL),(12,0,'家电维修','appliance','fa-plug','各类家电安装维修',6,1,NULL,NULL,NULL,1,NULL,NULL),(13,0,'安防监控','security','fa-video','监控安装安防系统',7,1,NULL,NULL,NULL,1,NULL,NULL),(14,0,'建筑家装','construction','fa-hard-hat','室内装修建筑施工',8,1,NULL,NULL,NULL,1,NULL,NULL),(15,0,'寄存转运','storage','fa-box','行李寄存物品转运',9,1,NULL,NULL,NULL,1,NULL,NULL),(16,0,'机场接送','airport','fa-plane','机场接送包车服务',10,1,NULL,NULL,NULL,1,NULL,NULL),(17,0,'汽修保养','auto','fa-car','汽车维修保养服务',11,1,NULL,NULL,NULL,1,NULL,NULL),(18,0,'IT服务','it','fa-laptop','电脑网络IT支持',12,1,'网站开发 电脑维修 数据恢复','网站开发 电脑维修 数据恢复','网站开发 电脑维修 数据恢复',1,NULL,'2026-02-26 22:15:44'),(19,0,'刷漆补修','painting','fa-paint-brush','墙面刷漆修补翻新',13,1,NULL,NULL,NULL,1,NULL,NULL),(20,0,'宠物服务','pet','fa-paw','宠物寄养美容服务',14,1,NULL,NULL,NULL,1,NULL,NULL);
/*!40000 ALTER TABLE `service_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  `group` varchar(50) DEFAULT 'general',
  `description` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`),
  KEY `idx_key` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'platform_fee_rate','0.10','payment','平台佣金比例','2026-02-26 03:57:47','2026-02-26 03:57:47'),(2,'site_title','华人帮 CNAU','general','站点标题','2026-02-26 03:57:47','2026-02-26 03:57:47'),(3,'contact_email','support@cnau.local','general','联系邮箱','2026-02-26 03:57:47','2026-02-26 03:57:47'),(4,'base_url','','general','站点域名（用于Stripe回调/链接生成，如 https://xxx.com ）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(5,'stripe_secret_key','','stripe','Stripe Secret Key（sk_...）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(6,'stripe_webhook_secret','','stripe','Stripe Webhook Secret（whsec_...）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(7,'stripe_platform_fee_rate','0.10','stripe','平台佣金比例（0.10=10%）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(8,'sms_url','','sms','短信通道接口URL（POST JSON：to,message,sender）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(9,'sms_method','POST','sms','短信HTTP方法','2026-02-26 03:57:47','2026-02-26 12:07:30'),(10,'sms_api_key','','sms','短信通道API Key（可选，Bearer）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(11,'sms_sender','','sms','短信Sender（可选）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(12,'sms_tpl_otp','【华人帮】验证码：{code}，5分钟内有效。','sms','短信验证码模板','2026-02-26 03:57:47','2026-02-26 12:07:30'),(13,'sms_enabled','0','sms','是否启用短信通知（1=启用）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(14,'email_enabled','1','email','是否启用邮件通知（1=启用）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(15,'smtp_host','','email','SMTP Host','2026-02-26 03:57:47','2026-02-26 12:07:30'),(16,'smtp_port','587','email','SMTP Port','2026-02-26 03:57:47','2026-02-26 12:07:30'),(17,'smtp_secure','tls','email','SMTP Secure: tls/ssl/none','2026-02-26 03:57:47','2026-02-26 12:07:30'),(18,'smtp_user','','email','SMTP Username','2026-02-26 03:57:47','2026-02-26 12:07:30'),(19,'smtp_pass','','email','SMTP Password','2026-02-26 03:57:47','2026-02-26 12:07:30'),(20,'smtp_from','','email','From Email (must be allowed by SMTP)','2026-02-26 03:57:47','2026-02-26 12:07:30'),(21,'notify_default_lang','zh','notify','默认语言：zh/en','2026-02-26 03:57:47','2026-02-26 12:07:30'),(22,'notify_blacklist_phones','','notify','不发送短信的号码（逗号分隔）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(23,'notify_blacklist_emails','','notify','不发送邮件的邮箱（逗号分隔）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(24,'admin_notify_enabled','0','notify','是否通知管理员（1=启用）','2026-02-26 03:57:47','2026-02-26 12:07:30'),(25,'admin_notify_phone','','notify','管理员短信接收号码','2026-02-26 03:57:47','2026-02-26 12:07:30'),(26,'admin_notify_email','','notify','管理员邮件接收邮箱','2026-02-26 03:57:47','2026-02-26 12:07:30'),(27,'notify_event_order_created','sms,email,inapp','notify','订单创建通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(28,'notify_event_order_accepted','sms,email,inapp','notify','接单通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(29,'notify_event_order_rejected','sms,email,inapp','notify','拒单通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(30,'notify_event_order_completed','sms,email,inapp','notify','完成通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(31,'notify_event_payment_selected','sms,email,inapp','notify','选择支付方式通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(32,'notify_event_payment_paid','sms,email,inapp','notify','支付成功通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(33,'notify_event_review_created','sms,email,inapp','notify','评价通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(34,'notify_event_reply_created','sms,email,inapp','notify','回复通知渠道','2026-02-26 03:57:47','2026-02-26 12:07:30'),(35,'tpl_order_created_sms','你有新订单：#{order_no}，请尽快处理。{link}','tpl','师傅短信：新订单','2026-02-26 03:57:47','2026-02-26 12:07:30'),(36,'tpl_order_created_user_sms','你的订单已提交：#{order_no}。{link}','tpl','用户短信：下单成功','2026-02-26 03:57:47','2026-02-26 12:07:30'),(37,'tpl_payment_paid_user_sms','订单#{order_no} 支付成功。{link}','tpl','用户短信：支付成功','2026-02-26 03:57:47','2026-02-26 12:07:30'),(38,'tpl_payment_paid_master_sms','订单#{order_no} 用户已支付。{link}','tpl','师傅短信：用户已支付','2026-02-26 03:57:47','2026-02-26 12:07:30'),(39,'tpl_review_created_master_sms','订单#{order_no} 收到用户评价：{rating}星。{link}','tpl','师傅短信：收到评价','2026-02-26 03:57:47','2026-02-26 12:07:30'),(40,'tpl_reply_created_user_sms','订单#{order_no} 师傅已回复评价。{link}','tpl','用户短信：收到回复','2026-02-26 03:57:47','2026-02-26 12:07:30'),(41,'tpl_email_subject_default','华人帮通知：{title}','tpl','邮件主题模板','2026-02-26 03:57:47','2026-02-26 12:07:30'),(42,'tpl_email_body_default','<p>{content}</p><p><a href=\"{link}\">查看详情</a></p>','tpl','邮件正文模板(HTML)','2026-02-26 03:57:47','2026-02-26 12:07:30'),(43,'tpl_admin_alert_sms','管理员提醒：{title} #{order_no} {status}','tpl','管理员短信模板','2026-02-26 03:57:47','2026-02-26 03:57:47'),(44,'tpl_admin_alert_email_subject','管理员提醒：{title} #{order_no}','tpl','管理员邮件主题模板','2026-02-26 03:57:47','2026-02-26 03:57:47'),(45,'tpl_admin_alert_email_body','<p>{content}</p><p>订单：#{order_no}</p><p>状态：{status}</p><p><a href=\"{link}\">打开</a></p>','tpl','管理员邮件正文模板','2026-02-26 03:57:47','2026-02-26 03:57:47');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_codes`
--

DROP TABLE IF EXISTS `sms_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_codes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `phone` varchar(20) NOT NULL,
  `code` varchar(10) NOT NULL,
  `purpose` varchar(20) NOT NULL DEFAULT 'login',
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_phone` (`phone`),
  KEY `idx_expires` (`expires_at`),
  KEY `idx_used` (`used_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_codes`
--

LOCK TABLES `sms_codes` WRITE;
/*!40000 ALTER TABLE `sms_codes` DISABLE KEYS */;
/*!40000 ALTER TABLE `sms_codes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_logs`
--

DROP TABLE IF EXISTS `sms_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `phone` varchar(20) NOT NULL,
  `message` varchar(500) NOT NULL,
  `provider_url` varchar(500) NOT NULL,
  `http_code` int(11) DEFAULT 0,
  `response` mediumtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_phone` (`phone`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_logs`
--

LOCK TABLES `sms_logs` WRITE;
/*!40000 ALTER TABLE `sms_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `sms_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stripe_webhook_events`
--

DROP TABLE IF EXISTS `stripe_webhook_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stripe_webhook_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `event_id` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL,
  `payload` mediumtext NOT NULL,
  `received_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `event_id` (`event_id`),
  KEY `idx_type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stripe_webhook_events`
--

LOCK TABLES `stripe_webhook_events` WRITE;
/*!40000 ALTER TABLE `stripe_webhook_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `stripe_webhook_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `nickname` varchar(50) DEFAULT NULL,
  `status` tinyint(4) DEFAULT 1,
  `last_login_at` timestamp NULL DEFAULT NULL,
  `last_login_ip` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_phone` (`phone`),
  KEY `idx_email` (`email`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,'+61400000001','demo_user@cnau.local','$2b$10$W5qk/keWVPe4WiYeIKCqOuGqq12AUgMgE2dJAA1P5w2RMuwigSaoq',NULL,'演示用户',1,NULL,NULL,'2026-02-26 03:57:47','2026-02-26 10:33:18'),(2,NULL,'0400000000','demo_master@cnau.local','$2b$10$6e7hniUv.mqjsFE6RplRPugJkvCWkixQrPpdGJqfIZSztzV9VKFP2',NULL,'演示师傅',1,NULL,NULL,'2026-02-26 03:57:47','2026-02-26 04:19:26'),(3,NULL,'0401976555',NULL,'$2y$10$.K8wwd9WwcZ/bIK3F3kuPOfXUZZeXTR5kjaxM.n.FhriMkhVjCHpy',NULL,'雪狼',1,NULL,NULL,'2026-02-26 04:26:50','2026-02-26 04:26:50'),(4,NULL,'0403333678','xuzhongkui@gmail.com','$2y$10$R85I3vs1jMYBlyl7gQLv1evTJyIvXA5slU9MOkMGud7OOtS8aMZbm',NULL,'雪狼',1,NULL,NULL,'2026-02-26 04:48:02','2026-02-26 04:48:02'),(5,NULL,'0499999999','test@test.com','$2y$10$9inmolpY2UQ3fXd4RMjr4utk7lHPc1T//F1VioueU48qLuopMNZdS',NULL,'测试师傅',1,NULL,NULL,'2026-02-26 23:04:16','2026-02-26 23:04:16');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-27  0:30:09
