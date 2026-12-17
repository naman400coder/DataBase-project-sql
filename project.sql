CREATE DATABASE  IF NOT EXISTS `airline_booking_p3` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `airline_booking_p3`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: airline_booking_p3
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `aircraft`
--

DROP TABLE IF EXISTS `aircraft`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aircraft` (
  `Aircraft_ID` int NOT NULL AUTO_INCREMENT,
  `Registration_No` varchar(15) NOT NULL,
  `Model` varchar(50) NOT NULL,
  `Economy_Seats` int NOT NULL,
  `Business_Seats` int NOT NULL,
  PRIMARY KEY (`Aircraft_ID`),
  UNIQUE KEY `Registration_No` (`Registration_No`),
  KEY `fk_aircraft_model` (`Model`),
  CONSTRAINT `fk_aircraft_model` FOREIGN KEY (`Model`) REFERENCES `aircraft_model` (`Model`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `aircraft_chk_1` CHECK ((`Economy_Seats` >= 0)),
  CONSTRAINT `aircraft_chk_2` CHECK ((`Business_Seats` >= 0)),
  CONSTRAINT `chk_aircraft_capacity` CHECK (((`Economy_Seats` + `Business_Seats`) > 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aircraft`
--

LOCK TABLES `aircraft` WRITE;
/*!40000 ALTER TABLE `aircraft` DISABLE KEYS */;
INSERT INTO `aircraft` VALUES (1,'VT-IZA','A320neo',168,12),(2,'VT-EXA','A321neo',180,12),(3,'VT-YAA','737 MAX 8',189,0);
/*!40000 ALTER TABLE `aircraft` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aircraft_model`
--

DROP TABLE IF EXISTS `aircraft_model`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aircraft_model` (
  `Model` varchar(50) NOT NULL,
  `Manufacturer` varchar(50) NOT NULL,
  PRIMARY KEY (`Model`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aircraft_model`
--

LOCK TABLES `aircraft_model` WRITE;
/*!40000 ALTER TABLE `aircraft_model` DISABLE KEYS */;
INSERT INTO `aircraft_model` VALUES ('737 MAX 8','Boeing'),('A320neo','Airbus'),('A321neo','Airbus');
/*!40000 ALTER TABLE `aircraft_model` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aircraft_model_variant`
--

DROP TABLE IF EXISTS `aircraft_model_variant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aircraft_model_variant` (
  `Aircraft_ID` int NOT NULL,
  `Variant` varchar(30) NOT NULL,
  PRIMARY KEY (`Aircraft_ID`,`Variant`),
  CONSTRAINT `fk_variant_aircraft` FOREIGN KEY (`Aircraft_ID`) REFERENCES `aircraft` (`Aircraft_ID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Dumping data for table `aircraft_model_variant`
--

LOCK TABLES `aircraft_model_variant` WRITE;
/*!40000 ALTER TABLE `aircraft_model_variant` DISABLE KEYS */;
INSERT INTO `aircraft_model_variant` VALUES (1,'A320-251N'),(2,'A321-251NX'),(2,'A321LR'),(3,'737-8');
/*!40000 ALTER TABLE `aircraft_model_variant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `airline`
--

DROP TABLE IF EXISTS `airline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `airline` (
  `Airline_ID` int NOT NULL AUTO_INCREMENT,
  `Airline_Name` varchar(100) NOT NULL,
  `IATA_Code` char(2) NOT NULL,
  `Headquarters` varchar(100) DEFAULT NULL,
  `Contact_No` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Airline_ID`),
  UNIQUE KEY `IATA_Code` (`IATA_Code`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `airline`
--

LOCK TABLES `airline` WRITE;
/*!40000 ALTER TABLE `airline` DISABLE KEYS */;
INSERT INTO `airline` VALUES (1,'IndiGo','6E','Gurugram','01246173838','ops.indigo@example.com'),(2,'Air India','AI','New Delhi','01126966666','ops.airindia@example.com'),(3,'Akasa Air','QP','Mumbai','02269859999','ops.akasa@example.com');
/*!40000 ALTER TABLE `airline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `Booking_ID` char(6) NOT NULL,
  `Flight_ID` int NOT NULL,
  `Booking_Date` date NOT NULL,
  `Booking_Time` time NOT NULL,
  `Status` enum('Confirmed','Cancelled','Completed') NOT NULL DEFAULT 'Confirmed',
  `Total_Price` decimal(10,2) NOT NULL,
  `Payment_Status` enum('Pending','Paid','Failed','Refunded') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`Booking_ID`),
  KEY `fk_booking_flight` (`Flight_ID`),
  CONSTRAINT `fk_booking_flight` FOREIGN KEY (`Flight_ID`) REFERENCES `flight` (`Flight_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `booking_chk_1` CHECK ((`Total_Price` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES ('H5JD3K',4,'2026-11-12','11:20:00','Confirmed',7000.00,'Paid'),('K7XQ2A',1,'2026-11-10','10:15:00','Confirmed',12500.00,'Paid'),('M3PZ8D',2,'2026-11-11','18:40:00','Confirmed',20300.00,'Paid'),('R2WN6F',4,'2026-11-09','21:30:00','Cancelled',7000.00,'Refunded'),('T9LB4C',3,'2026-11-12','09:05:00','Confirmed',4800.00,'Pending');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_booking_before_insert` BEFORE INSERT ON `booking` FOR EACH ROW BEGIN
    DECLARE v_departure     DATETIME;
    DECLARE v_flight_status VARCHAR(10);
    DECLARE v_booked_at     DATETIME;
    DECLARE v_msg           VARCHAR(128);

    SET v_departure     = (SELECT Departure_DateTime FROM Flight WHERE Flight_ID = NEW.Flight_ID);
    SET v_flight_status = (SELECT Status             FROM Flight WHERE Flight_ID = NEW.Flight_ID);

    IF v_departure IS NULL THEN
        SET v_msg = CONCAT('Booking ', NEW.Booking_ID, ' rejected: flight ',
                           IFNULL(NEW.Flight_ID, 'NULL'), ' does not exist');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    IF v_flight_status = 'Cancelled' THEN
        SET v_msg = CONCAT('Booking ', NEW.Booking_ID, ' rejected: flight ',
                           NEW.Flight_ID, ' is cancelled');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    SET v_booked_at = TIMESTAMP(NEW.Booking_Date, NEW.Booking_Time);

    IF v_booked_at >= v_departure THEN
        SET v_msg = CONCAT('BR5 violated: booking ', NEW.Booking_ID, ' made at ', v_booked_at,
                           ' is not before departure ', v_departure);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `booking_passenger`
--

DROP TABLE IF EXISTS `booking_passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_passenger` (
  `Booking_ID` char(6) NOT NULL,
  `Passenger_ID` int NOT NULL,
  `Seat_ID` int DEFAULT NULL,
  `Check_in_Status` enum('Checked-in','Not-checked') NOT NULL DEFAULT 'Not-checked',
  `Boarding_Pass_No` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Booking_ID`,`Passenger_ID`),
  UNIQUE KEY `Boarding_Pass_No` (`Boarding_Pass_No`),
  UNIQUE KEY `uq_booking_seat` (`Booking_ID`,`Seat_ID`),
  KEY `fk_bp_passenger` (`Passenger_ID`),
  KEY `fk_bp_seat` (`Seat_ID`),
  CONSTRAINT `fk_bp_booking` FOREIGN KEY (`Booking_ID`) REFERENCES `booking` (`Booking_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_bp_passenger` FOREIGN KEY (`Passenger_ID`) REFERENCES `passenger` (`Passenger_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_bp_seat` FOREIGN KEY (`Seat_ID`) REFERENCES `seat` (`Seat_ID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_passenger`
--

LOCK TABLES `booking_passenger` WRITE;
/*!40000 ALTER TABLE `booking_passenger` DISABLE KEYS */;
INSERT INTO `booking_passenger` VALUES ('H5JD3K',1,2,'Not-checked',NULL),('K7XQ2A',1,2,'Checked-in','BP-6E2134-0001'),('K7XQ2A',2,3,'Not-checked',NULL),('M3PZ8D',3,5,'Not-checked',NULL),('R2WN6F',5,NULL,'Not-checked',NULL),('T9LB4C',4,7,'Not-checked',NULL);
/*!40000 ALTER TABLE `booking_passenger` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_bp_seat_insert` BEFORE INSERT ON `booking_passenger` FOR EACH ROW BEGIN
  CALL check_seat_assignment(NEW.Booking_ID, NEW.Passenger_ID, NEW.Seat_ID);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_bp_seat_update` BEFORE UPDATE ON `booking_passenger` FOR EACH ROW BEGIN
  CALL check_seat_assignment(NEW.Booking_ID, NEW.Passenger_ID, NEW.Seat_ID);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `cancellation`
--

DROP TABLE IF EXISTS `cancellation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancellation` (
  `Cancellation_ID` int NOT NULL AUTO_INCREMENT,
  `Ticket_ID` int NOT NULL,
  `Cancellation_Date` date NOT NULL,
  `Reason` varchar(200) DEFAULT NULL,
  `Refund_Amount` decimal(10,2) NOT NULL,
  `Refund_Status` enum('Processed','Pending') NOT NULL DEFAULT 'Pending',
  `Cancellation_Charges` decimal(10,2) NOT NULL,
  PRIMARY KEY (`Cancellation_ID`),
  UNIQUE KEY `Ticket_ID` (`Ticket_ID`),
  CONSTRAINT `fk_cancellation_ticket` FOREIGN KEY (`Ticket_ID`) REFERENCES `ticket` (`Ticket_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `cancellation_chk_1` CHECK ((`Refund_Amount` >= 0)),
  CONSTRAINT `cancellation_chk_2` CHECK ((`Cancellation_Charges` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancellation`
--

LOCK TABLES `cancellation` WRITE;
/*!40000 ALTER TABLE `cancellation` DISABLE KEYS */;
INSERT INTO `cancellation` VALUES (1,4,'2026-11-10','Change of travel plans',5500.00,'Processed',1500.00);
/*!40000 ALTER TABLE `cancellation` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_cancellation_after_insert` AFTER INSERT ON `cancellation` FOR EACH ROW BEGIN
    DECLARE v_booking_id    CHAR(6);
    DECLARE v_passenger_id  INT;
    DECLARE v_ticket_status VARCHAR(10);
    DECLARE v_fare          DECIMAL(10,2);
    DECLARE v_open_tickets  INT;
    DECLARE v_msg           VARCHAR(128);

    SET v_booking_id    = (SELECT Booking_ID   FROM Ticket WHERE Ticket_ID = NEW.Ticket_ID);
    SET v_passenger_id  = (SELECT Passenger_ID FROM Ticket WHERE Ticket_ID = NEW.Ticket_ID);
    SET v_ticket_status = (SELECT Status       FROM Ticket WHERE Ticket_ID = NEW.Ticket_ID);
    SET v_fare          = (SELECT Fare_Amount  FROM Ticket WHERE Ticket_ID = NEW.Ticket_ID);

    IF v_ticket_status <> 'Active' THEN
        SET v_msg = CONCAT('Ticket ', NEW.Ticket_ID, ' is ', v_ticket_status,
                           ' and cannot be cancelled');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    IF NEW.Refund_Amount + NEW.Cancellation_Charges <> v_fare THEN
        SET v_msg = CONCAT('Refund ', NEW.Refund_Amount, ' + charges ', NEW.Cancellation_Charges,
                           ' must equal fare ', v_fare, ' of ticket ', NEW.Ticket_ID);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    
    UPDATE Ticket
       SET Status = 'Cancelled'
     WHERE Ticket_ID = NEW.Ticket_ID;

    
    UPDATE Booking_Passenger
       SET Seat_ID = NULL
     WHERE Booking_ID = v_booking_id
       AND Passenger_ID = v_passenger_id;

    
    SET v_open_tickets = (SELECT COUNT(*) FROM Ticket
                          WHERE Booking_ID = v_booking_id AND Status <> 'Cancelled');
    IF v_open_tickets = 0 THEN
        UPDATE Booking
           SET Status = 'Cancelled'
         WHERE Booking_ID = v_booking_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `fare`
--

DROP TABLE IF EXISTS `fare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fare` (
  `Fare_ID` int NOT NULL AUTO_INCREMENT,
  `Route_ID` int NOT NULL,
  `Cabin_Class` enum('Economy','Business') NOT NULL,
  `Base_Price` decimal(10,2) NOT NULL,
  `Tax` decimal(10,2) NOT NULL DEFAULT '0.00',
  `Discount_Percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  `Advance_Days_Required` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Fare_ID`),
  UNIQUE KEY `uq_fare_route_class` (`Route_ID`,`Cabin_Class`),
  CONSTRAINT `fk_fare_route` FOREIGN KEY (`Route_ID`) REFERENCES `route` (`Route_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fare_chk_1` CHECK ((`Base_Price` > 0)),
  CONSTRAINT `fare_chk_2` CHECK ((`Tax` >= 0)),
  CONSTRAINT `fare_chk_3` CHECK ((`Discount_Percentage` between 0 and 100)),
  CONSTRAINT `fare_chk_4` CHECK ((`Advance_Days_Required` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fare`
--

LOCK TABLES `fare` WRITE;
/*!40000 ALTER TABLE `fare` DISABLE KEYS */;
INSERT INTO `fare` VALUES (1,1,'Economy',5500.00,650.00,0.00,0),(2,1,'Business',18000.00,1800.00,5.00,0),(3,2,'Economy',4200.00,500.00,0.00,0),(4,3,'Economy',6800.00,750.00,10.00,14),(5,4,'Economy',6200.00,700.00,0.00,0);
/*!40000 ALTER TABLE `fare` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flight`
--

DROP TABLE IF EXISTS `flight`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight` (
  `Flight_ID` int NOT NULL AUTO_INCREMENT,
  `Flight_No` varchar(10) NOT NULL,
  `Airline_ID` int NOT NULL,
  `Aircraft_ID` int NOT NULL,
  `Fare_ID` int NOT NULL,
  `Departure_DateTime` datetime NOT NULL,
  `Arrival_DateTime` datetime NOT NULL,
  `Status` enum('Scheduled','Delayed','Cancelled','Completed') NOT NULL DEFAULT 'Scheduled',
  `Price_Base` decimal(10,2) NOT NULL,
  PRIMARY KEY (`Flight_ID`),
  UNIQUE KEY `uq_flight_number_departure` (`Flight_No`,`Departure_DateTime`),
  UNIQUE KEY `uq_aircraft_departure` (`Aircraft_ID`,`Departure_DateTime`),
  KEY `fk_flight_airline` (`Airline_ID`),
  KEY `fk_flight_fare` (`Fare_ID`),
  CONSTRAINT `fk_flight_aircraft` FOREIGN KEY (`Aircraft_ID`) REFERENCES `aircraft` (`Aircraft_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_flight_airline` FOREIGN KEY (`Airline_ID`) REFERENCES `airline` (`Airline_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_flight_fare` FOREIGN KEY (`Fare_ID`) REFERENCES `fare` (`Fare_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_flight_times` CHECK ((`Departure_DateTime` < `Arrival_DateTime`)),
  CONSTRAINT `flight_chk_1` CHECK ((`Price_Base` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flight`
--

LOCK TABLES `flight` WRITE;
/*!40000 ALTER TABLE `flight` DISABLE KEYS */;
INSERT INTO `flight` VALUES (1,'6E2134',1,1,1,'2026-12-05 06:00:00','2026-12-05 08:10:00','Scheduled',5600.00),(2,'AI865',2,2,2,'2026-12-05 09:00:00','2026-12-05 11:10:00','Scheduled',18500.00),(3,'QP1402',3,3,3,'2026-12-06 07:30:00','2026-12-06 09:15:00','Scheduled',4300.00),(4,'6E5021',1,1,5,'2026-12-06 14:00:00','2026-12-06 16:35:00','Scheduled',6300.00);
/*!40000 ALTER TABLE `flight` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passenger`
--

DROP TABLE IF EXISTS `passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passenger` (
  `Passenger_ID` int NOT NULL AUTO_INCREMENT,
  `First_Name` varchar(50) NOT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Phone` char(10) NOT NULL,
  `Date_of_Birth` date NOT NULL,
  `Nationality` varchar(50) NOT NULL,
  `Passport_No` varchar(20) DEFAULT NULL,
  `Street` varchar(100) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `State` varchar(50) DEFAULT NULL,
  `Pincode` char(6) DEFAULT NULL,
  `Country` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Passenger_ID`),
  UNIQUE KEY `Email` (`Email`),
  UNIQUE KEY `Passport_No` (`Passport_No`),
  CONSTRAINT `chk_passenger_phone` CHECK (regexp_like(`Phone`,_cp850'^[0-9]{10}$'))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passenger`
--

LOCK TABLES `passenger` WRITE;
/*!40000 ALTER TABLE `passenger` DISABLE KEYS */;
INSERT INTO `passenger` VALUES (1,'Rohan','Mehta','rohan.mehta@example.com','9876543210','1998-04-12','Indian','P1234567','12 Mall Road','Patiala','Punjab','147001','India'),(2,'Priya','Sharma','priya.sharma@example.com','9876543211','2000-09-25','Indian',NULL,'45 Sector 17','Chandigarh','Chandigarh','160017','India'),(3,'Arjun','Singh','arjun.singh@example.com','9812345678','1985-01-30','Indian','R7654321','8 Model Town','Ludhiana','Punjab','141002','India'),(4,'Neha','Verma','neha.verma@example.com','9898989898','1995-07-08','Indian',NULL,'22 Andheri West','Mumbai','Maharashtra','400053','India'),(5,'Kabir','Gill','kabir.gill@example.com','9876501234','1992-11-19','Indian','S2468135','3 Jagadhri Road','Ambala','Haryana','134003','India');
/*!40000 ALTER TABLE `passenger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `Payment_ID` int NOT NULL AUTO_INCREMENT,
  `Booking_ID` char(6) NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `Payment_Date` date NOT NULL,
  `Payment_Time` time NOT NULL,
  `Method` enum('CreditCard','Debit','UPI','NetBanking') NOT NULL,
  `Status` enum('Success','Failed','Refunded') NOT NULL,
  `Gateway_Reference` varchar(50) NOT NULL,
  `Transaction_Timestamp` datetime NOT NULL,
  `Payment_Gateway_ID` varchar(30) NOT NULL,
  PRIMARY KEY (`Payment_ID`),
  UNIQUE KEY `Gateway_Reference` (`Gateway_Reference`),
  KEY `fk_payment_booking` (`Booking_ID`),
  CONSTRAINT `fk_payment_booking` FOREIGN KEY (`Booking_ID`) REFERENCES `booking` (`Booking_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `payment_chk_1` CHECK ((`Amount` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,'K7XQ2A',12500.00,'2026-11-10','10:16:00','UPI','Failed','RZP-TXN-000101','2026-11-10 10:16:40','RAZORPAY'),(2,'K7XQ2A',12500.00,'2026-11-10','10:18:00','UPI','Success','RZP-TXN-000102','2026-11-10 10:18:25','RAZORPAY'),(3,'M3PZ8D',20300.00,'2026-11-11','18:42:00','CreditCard','Success','PAYU-TXN-000201','2026-11-11 18:42:31','PAYU'),(4,'R2WN6F',7000.00,'2026-11-09','21:31:00','NetBanking','Refunded','RZP-TXN-000103','2026-11-09 21:31:50','RAZORPAY'),(5,'H5JD3K',7000.00,'2026-11-12','11:21:00','Debit','Success','RZP-TXN-000104','2026-11-12 11:21:15','RAZORPAY');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `route`
--

DROP TABLE IF EXISTS `route`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `route` (
  `Route_ID` int NOT NULL AUTO_INCREMENT,
  `Departure_City` varchar(50) NOT NULL,
  `Arrival_City` varchar(50) NOT NULL,
  `Distance_KM` decimal(8,2) NOT NULL,
  `Duration_Minutes` int NOT NULL,
  `Stops` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`Route_ID`),
  UNIQUE KEY `uq_route_cities` (`Departure_City`,`Arrival_City`),
  CONSTRAINT `chk_route_cities` CHECK ((`Departure_City` <> `Arrival_City`)),
  CONSTRAINT `route_chk_1` CHECK ((`Distance_KM` > 0)),
  CONSTRAINT `route_chk_2` CHECK ((`Duration_Minutes` > 0)),
  CONSTRAINT `route_chk_3` CHECK ((`Stops` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `route`
--

LOCK TABLES `route` WRITE;
/*!40000 ALTER TABLE `route` DISABLE KEYS */;
INSERT INTO `route` VALUES (1,'Delhi','Mumbai',1148.00,130,0),(2,'Mumbai','Bengaluru',842.00,105,0),(3,'Delhi','Bengaluru',1740.00,170,0),(4,'Chandigarh','Mumbai',1360.00,155,0);
/*!40000 ALTER TABLE `route` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seat`
--

DROP TABLE IF EXISTS `seat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seat` (
  `Seat_ID` int NOT NULL AUTO_INCREMENT,
  `Aircraft_ID` int NOT NULL,
  `Seat_Number` varchar(5) NOT NULL,
  `Cabin_Class` enum('Economy','Business') NOT NULL,
  `Status` enum('Available','Occupied','Blocked') NOT NULL DEFAULT 'Available',
  PRIMARY KEY (`Seat_ID`),
  UNIQUE KEY `uq_aircraft_seat` (`Aircraft_ID`,`Seat_Number`),
  KEY `fk_seat_position` (`Seat_Number`),
  CONSTRAINT `fk_seat_aircraft` FOREIGN KEY (`Aircraft_ID`) REFERENCES `aircraft` (`Aircraft_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_seat_position` FOREIGN KEY (`Seat_Number`) REFERENCES `seat_position` (`Seat_Number`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seat`
--

LOCK TABLES `seat` WRITE;
/*!40000 ALTER TABLE `seat` DISABLE KEYS */;
INSERT INTO `seat` VALUES (1,1,'1A','Business','Available'),(2,1,'12A','Economy','Available'),(3,1,'12B','Economy','Available'),(4,1,'12C','Economy','Available'),(5,2,'1A','Business','Available'),(6,2,'1C','Business','Available'),(7,3,'12A','Economy','Available'),(8,3,'14F','Economy','Blocked');
/*!40000 ALTER TABLE `seat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seat_position`
--

DROP TABLE IF EXISTS `seat_position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seat_position` (
  `Seat_Number` varchar(5) NOT NULL,
  `Row_No` int NOT NULL,
  `Column_Label` char(1) NOT NULL,
  PRIMARY KEY (`Seat_Number`),
  UNIQUE KEY `uq_seat_position` (`Row_No`,`Column_Label`),
  CONSTRAINT `chk_seat_code` CHECK ((`Seat_Number` = concat(`Row_No`,`Column_Label`))),
  CONSTRAINT `seat_position_chk_1` CHECK ((`Row_No` > 0)),
  CONSTRAINT `seat_position_chk_2` CHECK ((`Column_Label` between _cp850'A' and _cp850'K'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seat_position`
--

LOCK TABLES `seat_position` WRITE;
/*!40000 ALTER TABLE `seat_position` DISABLE KEYS */;
INSERT INTO `seat_position` VALUES ('1A',1,'A'),('1C',1,'C'),('12A',12,'A'),('12B',12,'B'),('12C',12,'C'),('14F',14,'F');
/*!40000 ALTER TABLE `seat_position` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket`
--

DROP TABLE IF EXISTS `ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket` (
  `Ticket_ID` int NOT NULL AUTO_INCREMENT,
  `Ticket_No` varchar(20) NOT NULL,
  `Booking_ID` char(6) NOT NULL,
  `Passenger_ID` int NOT NULL,
  `Issue_Date` date NOT NULL,
  `Status` enum('Active','Used','Cancelled') NOT NULL DEFAULT 'Active',
  `Fare_Amount` decimal(10,2) NOT NULL,
  `Baggage_Allowance_KG` decimal(5,2) NOT NULL DEFAULT '15.00',
  `Used_Baggage_KG` decimal(5,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`Ticket_ID`),
  UNIQUE KEY `Ticket_No` (`Ticket_No`),
  UNIQUE KEY `uq_ticket_booking_passenger` (`Booking_ID`,`Passenger_ID`),
  CONSTRAINT `fk_ticket_booking_passenger` FOREIGN KEY (`Booking_ID`, `Passenger_ID`) REFERENCES `booking_passenger` (`Booking_ID`, `Passenger_ID`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ticket_chk_1` CHECK ((`Fare_Amount` > 0)),
  CONSTRAINT `ticket_chk_2` CHECK ((`Used_Baggage_KG` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket`
--

LOCK TABLES `ticket` WRITE;
/*!40000 ALTER TABLE `ticket` DISABLE KEYS */;
INSERT INTO `ticket` VALUES (1,'0982100000001','K7XQ2A',1,'2026-11-10','Active',6250.00,15.00,0.00),(2,'0982100000002','K7XQ2A',2,'2026-11-10','Active',6250.00,15.00,0.00),(3,'0982100000003','M3PZ8D',3,'2026-11-11','Active',20300.00,30.00,0.00),(4,'0982100000004','R2WN6F',5,'2026-11-09','Cancelled',7000.00,15.00,0.00),(5,'0982100000005','H5JD3K',1,'2026-11-12','Active',7000.00,15.00,0.00);
/*!40000 ALTER TABLE `ticket` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_ticket_before_update` BEFORE UPDATE ON `ticket` FOR EACH ROW BEGIN
    DECLARE v_msg VARCHAR(128);

    IF OLD.Status = 'Cancelled' AND NEW.Status <> 'Cancelled' THEN
        SET v_msg = CONCAT('Ticket ', OLD.Ticket_No, ' is Cancelled and cannot be changed to ',
                           NEW.Status);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    IF NEW.Used_Baggage_KG > NEW.Baggage_Allowance_KG THEN
        SET v_msg = CONCAT('Baggage ', NEW.Used_Baggage_KG, ' kg exceeds allowance ',
                           NEW.Baggage_Allowance_KG, ' kg for ticket ', OLD.Ticket_No,
                           ' (was ', OLD.Used_Baggage_KG, ' kg)');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping routines for database 'airline_booking_p3'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_available_seats` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_available_seats`(p_flight_id INT) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_aircraft_id INT;
    DECLARE v_total_seats INT;
    DECLARE v_blocked     INT;
    DECLARE v_assigned    INT;

    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION RETURN NULL;

    
    IF p_flight_id IS NULL THEN
        RETURN NULL;
    END IF;

    SET v_aircraft_id = (SELECT Aircraft_ID FROM Flight WHERE Flight_ID = p_flight_id);

    
    IF v_aircraft_id IS NULL THEN
        RETURN NULL;
    END IF;

    
    SET v_total_seats = (SELECT Economy_Seats + Business_Seats
                         FROM Aircraft WHERE Aircraft_ID = v_aircraft_id);

    
    SET v_blocked = (SELECT COUNT(*) FROM Seat
                     WHERE Aircraft_ID = v_aircraft_id AND Status = 'Blocked');

    
    SET v_assigned = (SELECT COUNT(DISTINCT bp.Seat_ID)
                      FROM Booking_Passenger bp
                      JOIN Booking b ON b.Booking_ID = bp.Booking_ID
                      JOIN Seat    s ON s.Seat_ID    = bp.Seat_ID
                      WHERE b.Flight_ID = p_flight_id
                        AND b.Status   <> 'Cancelled'
                        AND s.Status   <> 'Blocked');

    RETURN GREATEST(v_total_seats - v_blocked - v_assigned, 0);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_final_price` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_final_price`(p_fare_id INT) RETURNS decimal(10,2)
    READS SQL DATA
BEGIN
    DECLARE v_base     DECIMAL(10,2);
    DECLARE v_tax      DECIMAL(10,2);
    DECLARE v_discount DECIMAL(5,2);
    DECLARE v_msg      VARCHAR(128);

    
    IF p_fare_id IS NULL THEN
        RETURN NULL;
    END IF;

    SET v_base     = (SELECT Base_Price          FROM Fare WHERE Fare_ID = p_fare_id);
    SET v_tax      = (SELECT Tax                 FROM Fare WHERE Fare_ID = p_fare_id);
    SET v_discount = (SELECT Discount_Percentage FROM Fare WHERE Fare_ID = p_fare_id);

    
    IF v_base IS NULL THEN
        SET v_msg = CONCAT('fn_final_price: Fare_ID ', p_fare_id, ' does not exist');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    RETURN ROUND(v_base + v_tax - (v_base * v_discount / 100), 2);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `check_seat_assignment` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `check_seat_assignment`(IN p_booking CHAR(6), IN p_passenger INT, IN p_seat INT)
BEGIN
  DECLARE v_flight INT;
  DECLARE v_flight_aircraft INT;
  DECLARE v_seat_aircraft INT;
  DECLARE v_clash INT;

  IF p_seat IS NOT NULL THEN
    SET v_flight          = (SELECT Flight_ID   FROM Booking WHERE Booking_ID = p_booking);
    SET v_flight_aircraft = (SELECT Aircraft_ID FROM Flight  WHERE Flight_ID  = v_flight);
    SET v_seat_aircraft   = (SELECT Aircraft_ID FROM Seat    WHERE Seat_ID    = p_seat);

    IF v_seat_aircraft <> v_flight_aircraft THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat does not belong to the aircraft operating this flight';
    END IF;

    
    SET v_clash = (SELECT COUNT(*)
                   FROM Booking_Passenger bp
                   JOIN Booking b ON b.Booking_ID = bp.Booking_ID
                   WHERE b.Flight_ID = v_flight
                     AND bp.Seat_ID  = p_seat
                     AND NOT (bp.Booking_ID = p_booking AND bp.Passenger_ID = p_passenger));
    IF v_clash > 0 THEN
      SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat already assigned on this flight';
    END IF;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `cur_flight_occupancy_report` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `cur_flight_occupancy_report`(IN p_airline_id INT)
BEGIN
    DECLARE v_done        INT DEFAULT 0;
    DECLARE v_flight_id   INT;
    DECLARE v_flight_no   VARCHAR(10);
    DECLARE v_departure   DATETIME;
    DECLARE v_status      VARCHAR(10);
    DECLARE v_total_seats INT;
    DECLARE v_booked      INT;
    DECLARE v_available   INT;
    DECLARE v_passengers  INT;
    DECLARE v_revenue     DECIMAL(12,2);
    DECLARE v_rows        INT DEFAULT 0;
    DECLARE v_errno       INT;
    DECLARE v_msg         VARCHAR(128);

    DECLARE cur_flights CURSOR FOR
        SELECT f.Flight_ID, f.Flight_No, f.Departure_DateTime, f.Status,
               a.Economy_Seats + a.Business_Seats
          FROM Flight f
          JOIN Aircraft a ON a.Aircraft_ID = f.Aircraft_ID
         WHERE p_airline_id IS NULL OR f.Airline_ID = p_airline_id
         ORDER BY f.Departure_DateTime, f.Flight_ID;

    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_errno = MYSQL_ERRNO, v_msg = MESSAGE_TEXT;
        SELECT CONCAT('Report not produced - error ', v_errno, ': ', v_msg) AS Report_Status;
    END;

    IF p_airline_id IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM Airline WHERE Airline_ID = p_airline_id) THEN
        SET v_msg = CONCAT('Airline_ID ', p_airline_id, ' does not exist');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    DROP TEMPORARY TABLE IF EXISTS tmp_flight_occupancy;
    CREATE TEMPORARY TABLE tmp_flight_occupancy (
        Flight_ID       INT,
        Flight_No       VARCHAR(10),
        Departure       DATETIME,
        Flight_Status   VARCHAR(10),
        Total_Seats     INT,
        Seats_Booked    INT,
        Available_Seats INT,
        Occupancy_Pct   DECIMAL(5,2),
        Passengers      INT,
        Revenue         DECIMAL(12,2)
    );

    OPEN cur_flights;

    flight_loop: LOOP
        FETCH cur_flights INTO v_flight_id, v_flight_no, v_departure, v_status, v_total_seats;
        IF v_done = 1 THEN
            LEAVE flight_loop;
        END IF;

        
        SET v_booked = (SELECT COUNT(bp.Seat_ID)
                          FROM Booking_Passenger bp
                          JOIN Booking b ON b.Booking_ID = bp.Booking_ID
                         WHERE b.Flight_ID = v_flight_id AND b.Status <> 'Cancelled');

        SET v_passengers = (SELECT COUNT(*)
                              FROM Booking_Passenger bp
                              JOIN Booking b ON b.Booking_ID = bp.Booking_ID
                             WHERE b.Flight_ID = v_flight_id AND b.Status <> 'Cancelled');

        SET v_available = fn_available_seats(v_flight_id);

        SET v_revenue = (SELECT IFNULL(SUM(p.Amount), 0)
                           FROM Payment p
                           JOIN Booking b ON b.Booking_ID = p.Booking_ID
                          WHERE b.Flight_ID = v_flight_id AND p.Status = 'Success');

        INSERT INTO tmp_flight_occupancy
        VALUES (v_flight_id, v_flight_no, v_departure, v_status, v_total_seats, v_booked,
                v_available, ROUND(v_booked * 100 / v_total_seats, 2), v_passengers, v_revenue);

        SET v_rows = v_rows + 1;
    END LOOP;

    CLOSE cur_flights;

    SELECT * FROM tmp_flight_occupancy ORDER BY Departure, Flight_ID;
    SELECT v_rows AS Flights_Processed,
           (SELECT SUM(Revenue) FROM tmp_flight_occupancy) AS Total_Revenue;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `cur_issue_pending_tickets` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `cur_issue_pending_tickets`(
    IN  p_booking_id CHAR(6),
    OUT p_issued     INT,
    OUT p_skipped    INT)
BEGIN
    DECLARE v_done         INT DEFAULT 0;
    DECLARE v_booking_id   CHAR(6);
    DECLARE v_passenger_id INT;
    DECLARE v_passport     VARCHAR(20);
    DECLARE v_email        VARCHAR(100);
    DECLARE v_total_price  DECIMAL(10,2);
    DECLARE v_pax_count    INT;
    DECLARE v_fare         DECIMAL(10,2);
    DECLARE v_serial       BIGINT;
    DECLARE v_ticket_no    VARCHAR(20);
    DECLARE v_pay_status   VARCHAR(10);
    DECLARE v_errno        INT;
    DECLARE v_msg          VARCHAR(128);

    DECLARE cur_pending CURSOR FOR
        SELECT bp.Booking_ID, bp.Passenger_ID, p.Passport_No, p.Email, b.Total_Price,
               (SELECT COUNT(*) FROM Booking_Passenger x WHERE x.Booking_ID = bp.Booking_ID)
          FROM Booking_Passenger bp
          JOIN Booking   b ON b.Booking_ID   = bp.Booking_ID
          JOIN Passenger p ON p.Passenger_ID = bp.Passenger_ID
         WHERE b.Payment_Status = 'Paid'
           AND b.Status = 'Confirmed'
           AND NOT EXISTS (SELECT 1 FROM Ticket t
                            WHERE t.Booking_ID = bp.Booking_ID
                              AND t.Passenger_ID = bp.Passenger_ID)
           AND (p_booking_id IS NULL OR bp.Booking_ID = p_booking_id)
         ORDER BY bp.Booking_ID, bp.Passenger_ID;

    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_errno = MYSQL_ERRNO, v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SET p_issued  = 0;
        SET p_skipped = 0;
        SELECT CONCAT('No tickets issued (rolled back) - error ', v_errno, ': ', v_msg) AS Result;
    END;

    SET p_issued  = 0;
    SET p_skipped = 0;

    
    IF p_booking_id IS NOT NULL THEN
        SET v_pay_status = (SELECT Payment_Status FROM Booking WHERE Booking_ID = p_booking_id);
        IF v_pay_status IS NULL THEN
            SET v_msg = CONCAT('Booking ', p_booking_id, ' does not exist');
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
        ELSEIF v_pay_status <> 'Paid' THEN
            SET v_msg = CONCAT('BR4: booking ', p_booking_id, ' payment status is ', v_pay_status,
                               ', ticket needs Paid');
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
        END IF;
    END IF;

    DROP TEMPORARY TABLE IF EXISTS tmp_ticket_issue_log;
    CREATE TEMPORARY TABLE tmp_ticket_issue_log (
        Booking_ID   CHAR(6),
        Passenger_ID INT,
        Action       VARCHAR(10),
        Ticket_No    VARCHAR(20),
        Fare_Amount  DECIMAL(10,2),
        Note         VARCHAR(100)
    );

    
    SET v_serial = (SELECT IFNULL(MAX(CAST(SUBSTRING(Ticket_No, 6) AS UNSIGNED)), 0)
                      FROM Ticket
                     WHERE Ticket_No REGEXP '^09821[0-9]{8}$');

    START TRANSACTION;

    OPEN cur_pending;

    ticket_loop: LOOP
        FETCH cur_pending
         INTO v_booking_id, v_passenger_id, v_passport, v_email, v_total_price, v_pax_count;
        IF v_done = 1 THEN
            LEAVE ticket_loop;
        END IF;

        IF v_passport IS NULL OR TRIM(v_passport) = ''
           OR v_email IS NULL OR TRIM(v_email) = '' THEN
            
            SET p_skipped = p_skipped + 1;
            INSERT INTO tmp_ticket_issue_log
            VALUES (v_booking_id, v_passenger_id, 'SKIPPED', NULL, NULL,
                    IF(v_passport IS NULL OR TRIM(v_passport) = '',
                       'BR7: passport number missing', 'BR7: email missing'));
        ELSE
            SET v_serial = v_serial + 1;
            IF v_serial > 99999999 THEN
                SIGNAL SQLSTATE '45000'
                    SET MESSAGE_TEXT = 'Ticket number range 09821xxxxxxxx is full';
            END IF;
            SET v_ticket_no = CONCAT('09821', LPAD(v_serial, 8, '0'));
            SET v_fare      = ROUND(v_total_price / v_pax_count, 2);

            INSERT INTO Ticket (Ticket_No, Booking_ID, Passenger_ID, Issue_Date, Status, Fare_Amount)
            VALUES (v_ticket_no, v_booking_id, v_passenger_id, CURDATE(), 'Active', v_fare);

            SET p_issued = p_issued + 1;
            INSERT INTO tmp_ticket_issue_log
            VALUES (v_booking_id, v_passenger_id, 'ISSUED', v_ticket_no, v_fare,
                    CONCAT('Ticket_ID ', LAST_INSERT_ID()));
        END IF;
    END LOOP;

    CLOSE cur_pending;

    COMMIT;

    SELECT * FROM tmp_ticket_issue_log;
    SELECT p_issued AS Tickets_Issued, p_skipped AS Passengers_Skipped;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_assign_seat` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_assign_seat`(
    IN  p_booking_id   CHAR(6),
    IN  p_passenger_id INT,
    IN  p_seat_id      INT,
    OUT p_message      VARCHAR(255))
BEGIN
    DECLARE v_not_found      INT DEFAULT 0;
    DECLARE v_booking_status VARCHAR(10);
    DECLARE v_departure      DATETIME;
    DECLARE v_old_seat       INT;
    DECLARE v_seat_number    VARCHAR(5);
    DECLARE v_seat_status    VARCHAR(10);
    DECLARE v_errno          INT;
    DECLARE v_msg            VARCHAR(128);

    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_not_found = 1;

    
    DECLARE EXIT HANDLER FOR SQLSTATE '45000'
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SET p_message = CONCAT('REJECTED: ', v_msg);
    END;

    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_errno = MYSQL_ERRNO, v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SET p_message = CONCAT('ERROR ', v_errno, ': ', v_msg);
    END;

    SET p_message = NULL;

    IF p_booking_id IS NULL OR p_passenger_id IS NULL OR p_seat_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Booking ID, passenger ID and seat ID are all required';
    END IF;

    START TRANSACTION;

    
    SELECT b.Status, f.Departure_DateTime
      INTO v_booking_status, v_departure
      FROM Booking b
      JOIN Flight  f ON f.Flight_ID = b.Flight_ID
     WHERE b.Booking_ID = p_booking_id
       FOR UPDATE;

    IF v_not_found = 1 THEN
        SET v_msg = CONCAT('Booking ', p_booking_id, ' does not exist');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
    IF v_booking_status = 'Cancelled' THEN
        SET v_msg = CONCAT('Booking ', p_booking_id, ' is cancelled');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
    IF v_departure <= NOW() THEN
        SET v_msg = CONCAT('Flight of booking ', p_booking_id, ' already departed at ', v_departure);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    
    SELECT Seat_ID
      INTO v_old_seat
      FROM Booking_Passenger
     WHERE Booking_ID = p_booking_id
       AND Passenger_ID = p_passenger_id
       FOR UPDATE;

    IF v_not_found = 1 THEN
        SET v_msg = CONCAT('Passenger ', p_passenger_id, ' is not on booking ', p_booking_id);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    
    SELECT Seat_Number, Status
      INTO v_seat_number, v_seat_status
      FROM Seat
     WHERE Seat_ID = p_seat_id;

    IF v_not_found = 1 THEN
        SET v_msg = CONCAT('Seat_ID ', p_seat_id, ' does not exist');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
    IF v_seat_status = 'Blocked' THEN
        SET v_msg = CONCAT('Seat ', v_seat_number, ' (Seat_ID ', p_seat_id, ') is Blocked');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    
    
    UPDATE Booking_Passenger
       SET Seat_ID = p_seat_id
     WHERE Booking_ID = p_booking_id
       AND Passenger_ID = p_passenger_id;

    COMMIT;

    SET p_message = CONCAT('SUCCESS: seat ', v_seat_number, ' (Seat_ID ', p_seat_id,
                           ') assigned to passenger ', p_passenger_id, ' on booking ', p_booking_id,
                           IF(v_old_seat IS NULL, '',
                              CONCAT('; previous Seat_ID ', v_old_seat, ' released')));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cancel_ticket` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cancel_ticket`(
    IN    p_ticket_id      INT,
    IN    p_reason         VARCHAR(200),
    OUT   p_refund_amount  DECIMAL(10,2),
    OUT   p_status_msg     VARCHAR(255),
    INOUT p_total_refunded DECIMAL(12,2))
BEGIN
    DECLARE v_not_found     INT DEFAULT 0;
    DECLARE v_fare          DECIMAL(10,2);
    DECLARE v_ticket_status VARCHAR(10);
    DECLARE v_departure     DATETIME;
    DECLARE v_hours_left    INT;
    DECLARE v_charge_pct    DECIMAL(5,2);
    DECLARE v_charge        DECIMAL(10,2);
    DECLARE v_refund        DECIMAL(10,2);
    DECLARE v_errno         INT;
    DECLARE v_msg           VARCHAR(128);

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_not_found = 1;

    
    DECLARE EXIT HANDLER FOR SQLSTATE '45000'
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SET p_refund_amount = NULL;
        SET p_status_msg    = CONCAT('REJECTED: ', v_msg);
    END;

    
    DECLARE EXIT HANDLER FOR 1062
    BEGIN
        ROLLBACK;
        SET p_refund_amount = NULL;
        SET p_status_msg    = CONCAT('REJECTED: ticket ', p_ticket_id, ' already has a cancellation record');
    END;

    
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_errno = MYSQL_ERRNO, v_msg = MESSAGE_TEXT;
        ROLLBACK;
        SET p_refund_amount = NULL;
        SET p_status_msg    = CONCAT('ERROR ', v_errno, ': ', v_msg);
    END;

    SET p_refund_amount  = NULL;
    SET p_status_msg     = NULL;
    SET p_total_refunded = IFNULL(p_total_refunded, 0);

    IF p_ticket_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ticket ID must not be NULL';
    END IF;

    START TRANSACTION;

    
    SELECT t.Fare_Amount, t.Status, f.Departure_DateTime
      INTO v_fare, v_ticket_status, v_departure
      FROM Ticket  t
      JOIN Booking b ON b.Booking_ID = t.Booking_ID
      JOIN Flight  f ON f.Flight_ID  = b.Flight_ID
     WHERE t.Ticket_ID = p_ticket_id
       FOR UPDATE;

    IF v_not_found = 1 THEN
        SET v_msg = CONCAT('Ticket ', p_ticket_id, ' does not exist');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
    IF v_ticket_status <> 'Active' THEN
        SET v_msg = CONCAT('Ticket ', p_ticket_id, ' is already ', v_ticket_status);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;
    IF v_departure <= NOW() THEN
        SET v_msg = CONCAT('Ticket ', p_ticket_id, ': flight already departed at ', v_departure);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_msg;
    END IF;

    
    SET v_hours_left = TIMESTAMPDIFF(HOUR, NOW(), v_departure);
    IF v_hours_left > 7 * 24 THEN
        SET v_charge_pct = 10;
    ELSEIF v_hours_left >= 2 * 24 THEN
        SET v_charge_pct = 25;
    ELSE
        SET v_charge_pct = 50;
    END IF;

    SET v_charge = ROUND(v_fare * v_charge_pct / 100, 2);
    SET v_refund = v_fare - v_charge;

    
    INSERT INTO Cancellation (Ticket_ID, Cancellation_Date, Reason, Refund_Amount,
                              Refund_Status, Cancellation_Charges)
    VALUES (p_ticket_id, CURDATE(), p_reason, v_refund, 'Pending', v_charge);

    COMMIT;

    SET p_refund_amount  = v_refund;
    SET p_total_refunded = p_total_refunded + v_refund;
    SET p_status_msg     = CONCAT('SUCCESS: ticket ', p_ticket_id, ' cancelled ', v_hours_left,
                                  ' h before departure, charge ', v_charge_pct, '% = ', v_charge,
                                  ', refund = ', v_refund);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;