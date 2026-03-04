-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: cfif31.ru    Database: ISPr25-21_SkryabinaSA_04.03
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `CategoryProduct`
--

DROP TABLE IF EXISTS `CategoryProduct`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CategoryProduct` (
  `idCategoryProduct` int NOT NULL AUTO_INCREMENT,
  `Category` varchar(45) NOT NULL,
  PRIMARY KEY (`idCategoryProduct`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CategoryProduct`
--

LOCK TABLES `CategoryProduct` WRITE;
/*!40000 ALTER TABLE `CategoryProduct` DISABLE KEYS */;
INSERT INTO `CategoryProduct` VALUES (1,'Серьги'),(2,'Подвеска'),(3,'Ожерелье'),(4,'Браслет'),(5,'Брошь'),(6,'Кольцо'),(7,'Колье');
/*!40000 ALTER TABLE `CategoryProduct` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Compound`
--

DROP TABLE IF EXISTS `Compound`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Compound` (
  `idCompound` int NOT NULL AUTO_INCREMENT,
  `Article1` varchar(45) NOT NULL,
  `Quantity1` int NOT NULL,
  `Article2` varchar(45) NOT NULL,
  `Quantity2` int NOT NULL,
  PRIMARY KEY (`idCompound`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Compound`
--

LOCK TABLES `Compound` WRITE;
/*!40000 ALTER TABLE `Compound` DISABLE KEYS */;
INSERT INTO `Compound` VALUES (1,'А112Т4',1,'G843Y6',1),(2,'S648N6',2,'D493Y7',2),(3,'C635R4',1,'F735H6',1),(4,'S538J7',5,'V835G5',5),(5,'P846H6',2,'S530N6',2),(6,'S530N6',1,'S844B6',1),(7,'B846B6',4,'L486B6',2),(8,'H845N5',2,'F047G5',1),(9,'C453B6',1,'B835H6',1),(10,'B964G6',4,'N764H5',5);
/*!40000 ALTER TABLE `Compound` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Manufacturer`
--

DROP TABLE IF EXISTS `Manufacturer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Manufacturer` (
  `idManufacturer` int NOT NULL AUTO_INCREMENT,
  `Manufacturer` varchar(45) NOT NULL,
  PRIMARY KEY (`idManufacturer`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Manufacturer`
--

LOCK TABLES `Manufacturer` WRITE;
/*!40000 ALTER TABLE `Manufacturer` DISABLE KEYS */;
INSERT INTO `Manufacturer` VALUES (1,'ЮвелирКарат'),(2,'ЮвелирТорг');
/*!40000 ALTER TABLE `Manufacturer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `NameProduct`
--

DROP TABLE IF EXISTS `NameProduct`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NameProduct` (
  `idNameProduct` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(45) NOT NULL,
  PRIMARY KEY (`idNameProduct`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `NameProduct`
--

LOCK TABLES `NameProduct` WRITE;
/*!40000 ALTER TABLE `NameProduct` DISABLE KEYS */;
INSERT INTO `NameProduct` VALUES (1,'Серьги'),(2,'Подвеска'),(3,'Ожерелье'),(4,'Браслет'),(5,'Брошь'),(6,'Кольцо'),(7,'Колье');
/*!40000 ALTER TABLE `NameProduct` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PickUpPoint`
--

DROP TABLE IF EXISTS `PickUpPoint`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PickUpPoint` (
  `idPickUpPoint` int NOT NULL AUTO_INCREMENT,
  `Index` varchar(45) NOT NULL,
  `City` varchar(45) NOT NULL,
  `Street` varchar(45) NOT NULL,
  `Number` int NOT NULL,
  PRIMARY KEY (`idPickUpPoint`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PickUpPoint`
--

LOCK TABLES `PickUpPoint` WRITE;
/*!40000 ALTER TABLE `PickUpPoint` DISABLE KEYS */;
INSERT INTO `PickUpPoint` VALUES (1,'344288','г. Михайловка','ул. Чехова',1),(2,'614164','г.Михайловка','  ул. Степная',30),(3,'394242','г. Михайловка','ул. Коммунистическая',43),(4,'660540','г. Михайловка','ул. Солнечная',25),(5,'125837','г. Михайловка','ул. Шоссейная',40),(6,'125703','г. Михайловка','ул. Партизанская',49),(7,'625283','г. Михайловка','ул. Победы',46),(8,'614611','г. Михайловка','ул. Молодежная',50),(9,'454311','г.Михайловка','ул. Новая',19),(10,'660007','г.Михайловка','ул. Октябрьская',19),(11,'603036','г. Михайловка','ул. Садовая',4),(12,'450983','г.Михайловка','ул. Комсомольская',26),(13,'394782','г. Михайловка','ул. Чехова',3),(14,'603002','г. Михайловка','ул. Дзержинского',28),(15,'450558','г. Михайловка','ул. Набережная',30),(16,'394060','г.Михайловка','ул. Фрунзе',43),(17,'410661','г. Михайловка','ул. Школьная',50),(18,'625590','г. Михайловка','ул. Коммунистическая',20),(19,'625683','г. Михайловка','ул. 8 Марта',1),(20,'400562','г. Михайловка','ул. Зеленая',32),(21,'614510','г. Михайловка','ул. Маяковского',47),(22,'410542','г. Михайловка','ул. Светлая',46),(23,'620839','г. Михайловка','ул. Цветочная',8),(24,'443890','г. Михайловка','ул. Коммунистическая',1),(25,'603379','г. Михайловка','ул. Спортивная',46),(26,'603721','г. Михайловка','ул. Гоголя',41),(27,'410172','г. Михайловка','ул. Северная',13),(28,'420151','г. Михайловка','ул. Вишневая',32),(29,'125061','г. Михайловка','ул. Подгорная',8),(30,'630370','г. Михайловка','ул. Шоссейная',24),(31,'614753','г. Михайловка','ул. Полевая',35),(32,'426030','г. Михайловка','ул. Маяковского',44),(33,'450375','г. Михайловка ул. Клубная','44',44),(34,'625560','г. Михайловка','ул. Некрасова',12),(35,'630201','г. Михайловка','ул. Комсомольская',17),(36,'190949','г. Михайловка','ул. Мичурина',26);
/*!40000 ALTER TABLE `PickUpPoint` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Product`
--

DROP TABLE IF EXISTS `Product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Product` (
  `idProduct` int NOT NULL AUTO_INCREMENT,
  `ArticleID` int NOT NULL,
  `NameID` int NOT NULL,
  `Unit` varchar(45) NOT NULL,
  `Price` int NOT NULL,
  `Size` int NOT NULL,
  `ManufakturerID` int NOT NULL,
  `SupplierID` int NOT NULL,
  `CategoryID` int NOT NULL,
  `Discount` int NOT NULL,
  `Quantity` int NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Photo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idProduct`),
  KEY `Category_Product_idx` (`CategoryID`),
  KEY `Name_Product_idx` (`NameID`),
  KEY `Manufacturer_idx` (`ManufakturerID`),
  KEY `Supplier_Product_idx` (`SupplierID`),
  KEY `Compound_Product_idx` (`ArticleID`),
  CONSTRAINT `Category_Product` FOREIGN KEY (`CategoryID`) REFERENCES `CategoryProduct` (`idCategoryProduct`),
  CONSTRAINT `Compound_Product` FOREIGN KEY (`ArticleID`) REFERENCES `Compound` (`idCompound`),
  CONSTRAINT `Manufacturer_Product` FOREIGN KEY (`ManufakturerID`) REFERENCES `Manufacturer` (`idManufacturer`),
  CONSTRAINT `Name_Product` FOREIGN KEY (`NameID`) REFERENCES `NameProduct` (`idNameProduct`),
  CONSTRAINT `Supplier_Product` FOREIGN KEY (`SupplierID`) REFERENCES `Supplier` (`idSupplier`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Product`
--

LOCK TABLES `Product` WRITE;
/*!40000 ALTER TABLE `Product` DISABLE KEYS */;
INSERT INTO `Product` VALUES (1,1,1,'шт.',590,30,1,1,1,3,6,'Серьги серебряные в позолоте продёвки на цепочке \"Звезда\"','А112Т4.png'),(2,2,2,'шт.',240,25,2,2,2,3,6,'Подвеска серебряная с фианитами 2138729/9 Ювелир Карат','G843Y6.jpg'),(3,3,2,'шт.',140,10,2,2,2,2,16,'Подвеска серебряная в позолоте с фианитами 2139189/9п Ювелир Карат','G836H6.jpg'),(4,4,1,'шт.',990,5,1,1,1,4,5,'Серьги \"Бабочки\" в позолоте','S648N6.png'),(5,5,3,'шт.',79000,30,1,2,3,3,2,'Ожерелье Cordelia (муассанит, 11шт, 3,5мм, круг, BS Regular, 40см','D493Y7.jpg'),(6,6,1,'шт.',890,30,2,1,1,3,6,'Серьги со стразами Swarovski 2129919/96П Ювелир Карат','D936R6.jpg'),(7,7,1,'шт.',7000,25,1,2,1,3,6,'Серьги из золота 029038','S395J7.jpg'),(8,8,3,'шт.',590000,10,2,1,3,2,16,'Ожерелье Lace (муассанит, круг, BS Regular, 6,5мм, 2 муассанит Кр-57 6мм','C635R4.jpg'),(9,9,1,'шт.',12000,5,2,2,1,4,5,'Серьги из золота с эмалью','F735H6.jpg'),(10,10,1,'шт.',2300,30,1,2,1,3,2,'Серьги с 4 фианитами из серебра с позолотой','S538J7.jpg'),(11,1,2,'шт.',695,10,1,1,2,3,6,'Подвеска из золочёного серебра с фианитами',''),(12,2,2,'шт.',5195,5,2,2,2,3,6,'Подвеска из красного золота П142-4547',''),(13,3,1,'шт.',2900,15,1,1,1,2,16,'Серебряные серьги c ювелирной керамикой',''),(14,4,1,'шт.',6200,20,1,2,1,4,5,'Серьги-продевки из золота с фианитами',''),(15,5,1,'шт.',11545,25,2,2,1,3,2,'Серьги из золота с эмалью',''),(16,6,2,'шт.',2100,6,2,1,2,3,6,'Подвеска из серебра с позолотой',''),(17,7,4,'шт.',5900,15,1,2,4,3,6,'Браслет из золота \"Бесконечность\" яхонт',''),(18,8,1,'шт.',7000,30,1,2,1,2,16,'Серьги из красного золота',''),(19,9,1,'шт.',2400,25,2,1,1,4,5,'Серьги из серебра с позолотой',''),(20,10,5,'шт.',7100,10,1,2,5,3,2,'Брошь PLATINA jewelry из серебра 925 пробы с эмалью',''),(21,1,6,'шт.',1110,5,1,1,6,4,11,'Кольцо из серебра с позолотой',''),(22,2,1,'шт.',5200,30,2,2,1,3,6,'Серьги с фианитами и гематитами из серебра с позолотой',''),(23,3,1,'шт.',11000,15,2,1,1,3,6,'Серьги из красного золота',''),(24,4,2,'шт.',5300,25,1,2,2,2,16,'Подвеска из красного золота',''),(25,5,7,'шт.',2600,20,1,2,7,4,5,'Ювелирное колье из серебра 925 пробы с фианитами',''),(26,6,2,'шт.',4300,5,1,1,2,3,2,'Подвеска из красного золота',''),(27,7,7,'шт.',17500,5,2,2,7,3,9,'Колье Эстет Золотое колье',''),(28,8,2,'шт.',5350,5,2,2,2,2,6,'Подвеска с 1 бриллиантом из красного золота',''),(29,9,1,'шт.',10600,10,1,1,1,4,3,'Платина Серьги из красного золота без камней',''),(30,1,2,'шт',480,15,1,2,2,6,24,'Подвеска серебряная с фианитами','');
/*!40000 ALTER TABLE `Product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Role`
--

DROP TABLE IF EXISTS `Role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role` (
  `idRole` int NOT NULL AUTO_INCREMENT,
  `Role` varchar(45) NOT NULL,
  PRIMARY KEY (`idRole`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Role`
--

LOCK TABLES `Role` WRITE;
/*!40000 ALTER TABLE `Role` DISABLE KEYS */;
INSERT INTO `Role` VALUES (1,'Администратор'),(2,'Менеджер'),(3,'Клиент');
/*!40000 ALTER TABLE `Role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Status`
--

DROP TABLE IF EXISTS `Status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Status` (
  `idStatus` int NOT NULL AUTO_INCREMENT,
  `Status` varchar(45) NOT NULL,
  PRIMARY KEY (`idStatus`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Status`
--

LOCK TABLES `Status` WRITE;
/*!40000 ALTER TABLE `Status` DISABLE KEYS */;
INSERT INTO `Status` VALUES (1,'Новый'),(2,'Завершен');
/*!40000 ALTER TABLE `Status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Supplier`
--

DROP TABLE IF EXISTS `Supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Supplier` (
  `idSupplier` int NOT NULL AUTO_INCREMENT,
  `Supplier` varchar(45) NOT NULL,
  PRIMARY KEY (`idSupplier`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Supplier`
--

LOCK TABLES `Supplier` WRITE;
/*!40000 ALTER TABLE `Supplier` DISABLE KEYS */;
INSERT INTO `Supplier` VALUES (1,'SunLight'),(2,'Sokolov');
/*!40000 ALTER TABLE `Supplier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `User`
--

DROP TABLE IF EXISTS `User`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `User` (
  `idUser` int NOT NULL AUTO_INCREMENT,
  `RoleID` int NOT NULL,
  `LastName` varchar(45) NOT NULL,
  `FirstName` varchar(45) NOT NULL,
  `SurName` varchar(45) NOT NULL,
  `Login` varchar(45) NOT NULL,
  `Password` varchar(45) NOT NULL,
  PRIMARY KEY (`idUser`),
  KEY `user_role_idx` (`RoleID`),
  CONSTRAINT `user_role` FOREIGN KEY (`RoleID`) REFERENCES `Role` (`idRole`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `User`
--

LOCK TABLES `User` WRITE;
/*!40000 ALTER TABLE `User` DISABLE KEYS */;
INSERT INTO `User` VALUES (1,1,'Савин','Станислав','Гордеевич','dlh4o1tzrbse@yahoo.com','2L6KZG'),(2,1,'Григорьева','Есения','Александровна','rdgm3tpai7ch@outlook.com','uzWC67'),(3,1,'Копылова','Алиса','Кирилловна','048anwxsgze1@outlook.com','8ntwUp'),(4,2,'Кузнецов','Лев','Фёдорович','9zg4lmtik3ja@yahoo.com','YOyhfR'),(5,2,'Иванов','Михаил','Тимофеевич','1p4khxif7awq@mail.com','RSbvHv'),(6,2,'Крюков','Тимофей','Ильич','zu56nc4l30xm@outlook.com','rwVDh9'),(7,3,'Игнатов','Роман','Степанович','iuf9onrqs1l4@mail.com','LdNyos'),(8,3,'Анисимова','Алисия','Сергеевна','hkonmlp8tdy2@mail.com','gynQMT'),(9,3,'Лебедева','Софья','Марковна','9ovm3eqak0jz@mail.com','AtnDjr'),(10,3,'Волков','Богдан','Денисович','5lfozwx7erq2@outlook.com','JlFRCZ');
/*!40000 ALTER TABLE `User` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Zakaz`
--

DROP TABLE IF EXISTS `Zakaz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Zakaz` (
  `idZakaz` int NOT NULL AUTO_INCREMENT,
  `СompoundID` int NOT NULL,
  `DateZakaz` date NOT NULL,
  `DateDelivery` date NOT NULL,
  `PickUpPointID` int NOT NULL,
  `FIOID` int NOT NULL,
  `Code` int NOT NULL,
  `StatusID` int NOT NULL,
  PRIMARY KEY (`idZakaz`),
  KEY `Compound_Zakaz_idx` (`СompoundID`),
  KEY `User_Zakaz_idx` (`FIOID`),
  KEY `Status_Zakaz_idx` (`StatusID`),
  KEY `pick_Zakaz_idx` (`PickUpPointID`),
  CONSTRAINT `Compound_Zakaz` FOREIGN KEY (`СompoundID`) REFERENCES `Compound` (`idCompound`),
  CONSTRAINT `pick_Zakaz` FOREIGN KEY (`PickUpPointID`) REFERENCES `PickUpPoint` (`idPickUpPoint`),
  CONSTRAINT `Status_Zakaz` FOREIGN KEY (`StatusID`) REFERENCES `Status` (`idStatus`),
  CONSTRAINT `User_Zakaz` FOREIGN KEY (`FIOID`) REFERENCES `User` (`idUser`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Zakaz`
--

LOCK TABLES `Zakaz` WRITE;
/*!40000 ALTER TABLE `Zakaz` DISABLE KEYS */;
INSERT INTO `Zakaz` VALUES (1,1,'2022-05-19','2022-05-25',1,1,921,2),(2,2,'2022-05-20','2022-05-26',36,2,922,1),(3,3,'2022-05-21','2022-05-27',2,7,923,1),(4,4,'2022-05-23','2022-05-29',11,9,924,1),(5,5,'2022-05-23','2022-05-29',2,3,925,2),(6,6,'2022-05-24','2022-05-30',34,4,926,2),(7,7,'2022-05-25','2022-05-31',3,8,927,1),(8,8,'2022-05-27','2022-06-02',19,5,928,1),(9,9,'2022-05-27','2022-06-02',5,10,929,1),(10,10,'2022-05-28','2022-06-03',25,6,930,2);
/*!40000 ALTER TABLE `Zakaz` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-04 18:00:29
