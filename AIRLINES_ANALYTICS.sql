-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: airline_analytics
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `airlines`
--

DROP TABLE IF EXISTS `airlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `airlines` (
  `airline_id` int NOT NULL AUTO_INCREMENT,
  `airline_name` varchar(100) NOT NULL,
  `iata_code` char(3) NOT NULL,
  `country` varchar(50) NOT NULL,
  PRIMARY KEY (`airline_id`),
  UNIQUE KEY `iata_code` (`iata_code`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `airlines`
--

LOCK TABLES `airlines` WRITE;
/*!40000 ALTER TABLE `airlines` DISABLE KEYS */;
INSERT INTO `airlines` VALUES (1,'Air India','AI','India'),(2,'IndiGo','6E','India'),(3,'Emirates','EK','UAE'),(4,'Qatar Airways','QR','Qatar'),(5,'British Airways','BA','UK'),(6,'Singapore Airlines','SQ','Singapore'),(7,'American Airlines','AA','USA'),(8,'Lufthansa','LH','Germany'),(9,'Turkish Airlines','TK','Turkey'),(10,'Qantas','QF','Australia'),(11,'Etihad Airways','EY','UAE'),(12,'Cathay Pacific','CX','Hong Kong'),(13,'Malaysia Airlines','MH','Malaysia'),(14,'KLM','KL','Netherlands'),(15,'Air France','AF','France'),(16,'Japan Airlines','JL','Japan'),(17,'Swiss International Air Lines','LX','Switzerland'),(18,'Thai Airways','TG','Thailand'),(19,'Kenya Airways','KQ','Kenya'),(20,'AeroMexico','AM','Mexico'),(21,'Air New Zealand','NZ','New Zealand'),(22,'Philippine Airlines','PR','Philippines'),(23,'Royal Air Maroc','AT','Morocco'),(24,'Vietnam Airlines','VN','Vietnam'),(25,'EgyptAir','MS','Egypt');
/*!40000 ALTER TABLE `airlines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `airports`
--

DROP TABLE IF EXISTS `airports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `airports` (
  `airport_id` int NOT NULL AUTO_INCREMENT,
  `airport_name` varchar(150) NOT NULL,
  `city` varchar(80) NOT NULL,
  `country` varchar(80) NOT NULL,
  `iata_code` char(3) NOT NULL,
  PRIMARY KEY (`airport_id`),
  UNIQUE KEY `iata_code` (`iata_code`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `airports`
--

LOCK TABLES `airports` WRITE;
/*!40000 ALTER TABLE `airports` DISABLE KEYS */;
INSERT INTO `airports` VALUES (1,'Indira Gandhi International Airport','Delhi','India','DEL'),(2,'Chhatrapati Shivaji Maharaj International Airport','Mumbai','India','BOM'),(3,'Kempegowda International Airport','Bengaluru','India','BLR'),(4,'Dubai International Airport','Dubai','UAE','DXB'),(5,'Doha Hamad International Airport','Doha','Qatar','DOH'),(6,'Heathrow Airport','London','UK','LHR'),(7,'Singapore Changi Airport','Singapore','Singapore','SIN'),(8,'John F. Kennedy International Airport','New York','USA','JFK'),(9,'Los Angeles International Airport','Los Angeles','USA','LAX'),(10,'Frankfurt Airport','Frankfurt','Germany','FRA'),(11,'Istanbul Airport','Istanbul','Turkey','IST'),(12,'Sydney Kingsford Smith Airport','Sydney','Australia','SYD'),(13,'Abu Dhabi International Airport','Abu Dhabi','UAE','AUH'),(14,'Hong Kong International Airport','Hong Kong','Hong Kong','HKG'),(15,'Kuala Lumpur International Airport','Kuala Lumpur','Malaysia','KUL'),(16,'Amsterdam Schiphol Airport','Amsterdam','Netherlands','AMS'),(17,'Paris Charles de Gaulle Airport','Paris','France','CDG'),(18,'Tokyo Haneda Airport','Tokyo','Japan','HND'),(19,'Zurich Airport','Zurich','Switzerland','ZRH'),(20,'Suvarnabhumi Airport','Bangkok','Thailand','BKK'),(21,'Jomo Kenyatta International Airport','Nairobi','Kenya','NBO'),(22,'Mexico City International Airport','Mexico City','Mexico','MEX'),(23,'Auckland Airport','Auckland','New Zealand','AKL'),(24,'Ninoy Aquino International Airport','Manila','Philippines','MNL'),(25,'Cairo International Airport','Cairo','Egypt','CAI');
/*!40000 ALTER TABLE `airports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flights`
--

DROP TABLE IF EXISTS `flights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flights` (
  `flight_id` int NOT NULL AUTO_INCREMENT,
  `flight_number` varchar(10) NOT NULL,
  `airline_id` int NOT NULL,
  `origin_airport_id` int NOT NULL,
  `destination_airport_id` int NOT NULL,
  `departure_time` datetime NOT NULL,
  `arrival_time` datetime NOT NULL,
  `FARE` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`flight_id`),
  KEY `airline_id` (`airline_id`),
  KEY `origin_airport_id` (`origin_airport_id`),
  KEY `destination_airport_id` (`destination_airport_id`),
  CONSTRAINT `flights_ibfk_1` FOREIGN KEY (`airline_id`) REFERENCES `airlines` (`airline_id`),
  CONSTRAINT `flights_ibfk_2` FOREIGN KEY (`origin_airport_id`) REFERENCES `airports` (`airport_id`),
  CONSTRAINT `flights_ibfk_3` FOREIGN KEY (`destination_airport_id`) REFERENCES `airports` (`airport_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flights`
--

LOCK TABLES `flights` WRITE;
/*!40000 ALTER TABLE `flights` DISABLE KEYS */;
INSERT INTO `flights` VALUES (1,'AI101',1,1,6,'2025-08-15 06:00:00','2025-08-15 11:30:00','700'),(2,'6E202',2,2,3,'2025-08-16 09:15:00','2025-08-16 11:45:00','120.00'),(3,'EK303',3,4,8,'2025-08-17 02:00:00','2025-08-17 07:00:00','550.00'),(4,'QR404',4,5,17,'2025-08-18 13:00:00','2025-08-18 20:15:00','600.00'),(5,'BA505',5,6,18,'2025-08-19 08:45:00','2025-08-19 11:00:00','300.00'),(6,'SQ606',6,7,15,'2025-08-20 10:00:00','2025-08-20 16:30:00','480.00'),(7,'AA707',7,8,9,'2025-08-21 14:00:00','2025-08-21 16:45:00','200.00'),(8,'LH808',8,10,17,'2025-08-22 07:00:00','2025-08-22 09:15:00','250.00'),(9,'TK909',9,11,22,'2025-08-23 05:30:00','2025-08-23 14:30:00','720.00'),(10,'QF010',10,12,23,'2025-08-24 12:00:00','2025-08-24 20:45:00','820.00'),(11,'EY111',11,13,4,'2025-08-25 04:00:00','2025-08-25 06:00:00','150.00'),(12,'CX212',12,14,16,'2025-08-26 15:00:00','2025-08-26 21:15:00','500.00'),(13,'MH313',13,15,25,'2025-08-27 09:00:00','2025-08-27 13:45:00','350.00'),(14,'KL414',14,16,17,'2025-08-28 11:30:00','2025-08-28 13:30:00','220.00'),(15,'AF515',15,17,18,'2025-08-29 07:45:00','2025-08-29 09:15:00','180.00'),(16,'JL616',16,18,7,'2025-08-30 06:00:00','2025-08-30 14:00:00','780.00'),(17,'LX717',17,19,6,'2025-09-01 10:00:00','2025-09-01 15:30:00','410.00'),(18,'TG818',18,20,4,'2025-09-02 13:15:00','2025-09-02 15:45:00','140.00'),(19,'KQ919',19,21,6,'2025-09-03 07:30:00','2025-09-03 12:00:00','500.00'),(20,'AM020',20,22,16,'2025-09-04 08:00:00','2025-09-04 12:15:00','320.00'),(21,'NZ121',21,23,12,'2025-09-05 14:00:00','2025-09-05 21:45:00','860.00'),(22,'PR222',22,24,6,'2025-09-06 05:30:00','2025-09-06 10:15:00','400.00'),(23,'AT323',23,25,4,'2025-09-07 16:00:00','2025-09-07 20:45:00','380.00'),(24,'VN424',24,25,14,'2025-09-08 10:00:00','2025-09-08 15:45:00','420.00'),(25,'MS525',25,25,1,'2025-09-09 06:45:00','2025-09-09 12:30:00','290.00');
/*!40000 ALTER TABLE `flights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `passenger_bookings`
--

DROP TABLE IF EXISTS `passenger_bookings`;
/*!50001 DROP VIEW IF EXISTS `passenger_bookings`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `passenger_bookings` AS SELECT 
 1 AS `passenger_id`,
 1 AS `reservation_id`,
 1 AS `flight_id`,
 1 AS `amount`,
 1 AS `payment_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `passengers`
--

DROP TABLE IF EXISTS `passengers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passengers` (
  `passenger_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `dob` date NOT NULL,
  `nationality` varchar(50) NOT NULL,
  `passport_number` varchar(30) NOT NULL,
  PRIMARY KEY (`passenger_id`),
  UNIQUE KEY `passport_number` (`passport_number`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passengers`
--

LOCK TABLES `passengers` WRITE;
/*!40000 ALTER TABLE `passengers` DISABLE KEYS */;
INSERT INTO `passengers` VALUES (1,'Aarav','Sharma','Male','1990-05-14','India','IND90234567'),(2,'Priya','Verma','Female','1985-11-22','India','IND78451236'),(3,'Omar','Khan','Male','1978-03-09','UAE','UAE56234109'),(4,'Fatima','Al Zahra','Female','1995-07-19','UAE','UAE78342165'),(6,'Emily','Johnson','Female','1998-12-04','USA','USA98764531'),(7,'Daniel','Brown','Male','1987-09-26','UK','GBR67584920'),(8,'Sophie','Taylor','Female','1993-02-13','UK','GBR45129876'),(9,'Lucas','Müller','Male','1980-06-07','Germany','DEU89321456'),(10,'Anna','Schmidt','Female','1989-10-29','Germany','DEU56219834'),(11,'Mehmet','Yılmaz','Male','1975-01-22','Turkey','TUR98234567'),(12,'Elif','Demir','Female','1996-08-30','Turkey','TUR56219874'),(13,'Hiroshi','Tanaka','Male','1984-11-15','Japan','JPN78123456'),(14,'Yuki','Kobayashi','Female','1992-05-27','Japan','JPN89213465'),(15,'Pierre','Dubois','Male','1983-07-03','France','FRA45219873'),(16,'Marie','Lefevre','Female','1991-09-18','France','FRA89321457'),(17,'Lucas','Martens','Male','1988-03-05','Netherlands','NLD56129873'),(18,'Sanne','Visser','Female','1994-12-22','Netherlands','NLD89213456'),(19,'David','Nguyen','Male','1986-04-09','Singapore','SGP45219876'),(20,'Li','Hua','Female','1997-01-14','Hong Kong','HKG78192345'),(21,'Ahmad','Rahman','Male','1981-06-11','Qatar','QAT89213456'),(22,'Sara','Hassan','Female','1993-08-24','Qatar','QAT56219873'),(23,'Jack','Wilson','Male','1985-05-20','Australia','AUS89213456'),(24,'Olivia','Brown','Female','1999-03-12','Australia','AUS56129873'),(25,'Mohammed','Al Farsi','Male','1989-09-16','Malaysia','MYS78192345');
/*!40000 ALTER TABLE `passengers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `reservation_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` enum('Credit Card','Debit Card','UPI','Cash','Net Banking','PayPal') NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `reservation_id` (`reservation_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`reservation_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,550.00,'2025-01-05','Credit Card'),(2,2,780.50,'2025-01-10','UPI'),(3,3,320.75,'2025-01-15','Debit Card'),(4,4,1100.00,'2025-01-20','Net Banking'),(5,5,450.25,'2025-01-22','Cash'),(6,6,899.99,'2025-01-25','Credit Card'),(7,7,610.40,'2025-02-01','Debit Card'),(8,8,725.00,'2025-02-05','UPI'),(9,9,1200.60,'2025-02-07','PayPal'),(10,10,980.00,'2025-02-10','Credit Card'),(11,11,530.90,'2025-02-12','UPI'),(12,12,840.00,'2025-02-15','Net Banking'),(13,13,350.50,'2025-02-18','Debit Card'),(14,14,670.25,'2025-02-20','Cash'),(15,15,1550.00,'2025-02-22','Credit Card'),(16,16,710.75,'2025-02-25','Net Banking'),(17,17,430.00,'2025-03-01','UPI'),(18,18,925.60,'2025-03-03','PayPal'),(19,19,1020.80,'2025-03-05','Credit Card'),(20,20,500.00,'2025-03-08','Debit Card'),(21,21,880.30,'2025-03-10','UPI'),(22,22,1400.00,'2025-03-12','Credit Card'),(23,23,760.25,'2025-03-15','Net Banking'),(24,24,615.40,'2025-03-17','UPI'),(25,25,950.90,'2025-03-20','PayPal');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservations` (
  `reservation_id` int NOT NULL AUTO_INCREMENT,
  `passenger_id` int NOT NULL,
  `flight_id` int NOT NULL,
  `seat_class` enum('Economy','Business','First') NOT NULL,
  `booking_date` date NOT NULL,
  `status` enum('Confirmed','Cancelled','Pending') NOT NULL,
  PRIMARY KEY (`reservation_id`),
  KEY `passenger_id` (`passenger_id`),
  KEY `flight_id` (`flight_id`),
  CONSTRAINT `reservations_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`passenger_id`),
  CONSTRAINT `reservations_ibfk_2` FOREIGN KEY (`flight_id`) REFERENCES `flights` (`flight_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES (1,1,3,'Economy','2025-01-15','Confirmed'),(2,2,7,'Business','2025-01-18','Confirmed'),(3,3,12,'Economy','2025-01-20','Pending'),(4,4,5,'First','2025-01-22','Confirmed'),(5,5,1,'Economy','2025-01-25','Cancelled'),(6,6,9,'Business','2025-01-28','Confirmed'),(7,7,15,'Economy','2025-02-01','Confirmed'),(8,8,8,'First','2025-02-05','Pending'),(9,9,14,'Economy','2025-02-08','Confirmed'),(10,10,4,'Business','2025-02-10','Cancelled'),(11,11,6,'Economy','2025-02-12','Confirmed'),(12,12,18,'First','2025-02-15','Confirmed'),(13,13,11,'Economy','2025-02-17','Pending'),(14,14,20,'Business','2025-02-20','Confirmed'),(15,15,13,'Economy','2025-02-22','Confirmed'),(16,16,25,'First','2025-02-25','Confirmed'),(17,17,2,'Economy','2025-02-28','Cancelled'),(18,18,19,'Business','2025-03-02','Confirmed'),(19,19,17,'Economy','2025-03-05','Confirmed'),(20,20,21,'First','2025-03-08','Pending'),(21,21,10,'Economy','2025-03-10','Confirmed'),(22,22,24,'Business','2025-03-12','Confirmed'),(23,23,16,'Economy','2025-03-15','Cancelled'),(24,24,23,'First','2025-03-18','Confirmed'),(25,25,22,'Economy','2025-03-20','Confirmed');
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `passenger_bookings`
--

/*!50001 DROP VIEW IF EXISTS `passenger_bookings`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `passenger_bookings` AS select `p`.`passenger_id` AS `passenger_id`,`r`.`reservation_id` AS `reservation_id`,`r`.`flight_id` AS `flight_id`,`pay`.`amount` AS `amount`,`pay`.`payment_date` AS `payment_date` from ((`passengers` `p` join `reservations` `r` on((`p`.`passenger_id` = `r`.`passenger_id`))) left join `payments` `pay` on((`r`.`reservation_id` = `pay`.`reservation_id`))) */;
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

-- Dump completed on 2025-11-13 12:15:10
