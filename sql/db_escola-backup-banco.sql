-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: db_escola
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `tb_aluno_turma`
--

DROP TABLE IF EXISTS `tb_aluno_turma`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_aluno_turma` (
  `id_aluno_turma` int(11) NOT NULL AUTO_INCREMENT,
  `id_aluno_fk` int(11) DEFAULT NULL,
  `id_turma_fk` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_aluno_turma`),
  KEY `id_aluno_fk` (`id_aluno_fk`),
  KEY `id_turma_fk` (`id_turma_fk`),
  CONSTRAINT `tb_aluno_turma_ibfk_1` FOREIGN KEY (`id_aluno_fk`) REFERENCES `tb_alunos` (`id_aluno`),
  CONSTRAINT `tb_aluno_turma_ibfk_2` FOREIGN KEY (`id_turma_fk`) REFERENCES `tb_turmas` (`id_turma`)
) ENGINE=InnoDB AUTO_INCREMENT=1731 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_aluno_turma`
--

LOCK TABLES `tb_aluno_turma` WRITE;
/*!40000 ALTER TABLE `tb_aluno_turma` DISABLE KEYS */;
INSERT INTO `tb_aluno_turma` VALUES (1,1,1),(2,2,1),(3,3,1),(4,4,2),(5,5,2),(6,6,2),(7,7,3),(8,8,3),(9,9,3),(10,10,3),(11,11,4),(12,12,4),(13,13,4),(14,14,5),(15,15,5),(16,16,5),(21,21,7),(22,22,7),(23,23,7),(24,24,8),(25,25,8),(26,26,8),(27,27,9),(28,28,9),(29,29,9),(30,30,9),(31,31,10),(32,32,10),(33,33,10),(34,34,11),(35,35,11),(36,36,11),(37,37,12),(38,38,12),(39,39,12),(40,40,12),(41,41,13),(42,42,13),(43,43,13),(44,44,14),(45,45,14),(46,46,14),(47,47,15),(48,48,15),(49,49,15),(50,50,15),(52,102,17),(53,77,18),(54,134,19),(55,89,20),(56,23,21),(57,145,22),(58,61,23),(60,18,25),(63,120,28),(64,11,29),(65,72,30),(66,150,31),(67,65,32),(68,99,33),(69,41,34),(70,109,35),(71,27,36),(73,56,38),(74,80,39),(75,17,40),(76,93,1),(77,142,2),(79,70,4),(80,115,5),(81,12,6),(82,87,7),(85,101,10),(86,29,11),(89,95,14),(90,21,15),(92,124,17),(93,8,18),(101,19,26),(106,26,31),(108,59,33),(110,14,35),(128,58,13),(142,84,27),(144,12,29),(145,73,30),(146,151,31),(147,67,32),(148,98,33),(149,42,34),(150,111,35),(151,28,36),(153,57,38),(154,81,39),(155,16,40),(156,94,1),(157,144,2),(159,71,4),(160,113,5),(161,13,6),(162,86,7),(166,30,11),(170,20,15),(172,126,17),(181,24,26),(190,19,35),(202,62,7),(208,55,13),(210,31,15),(213,5,18),(217,112,22),(222,65,27),(224,33,29),(242,63,7),(251,55,16),(255,49,20),(288,59,13),(291,46,16),(301,25,26),(303,121,28),(319,85,4),(321,40,36),(331,18,6),(332,64,7),(335,105,10),(340,38,15),(366,72,1),(367,114,2),(369,87,4),(391,22,26),(392,68,27),(398,60,33),(399,96,34),(404,135,39),(408,32,3),(418,25,3),(422,65,7),(431,57,16),(456,73,1),(459,86,4),(462,67,7),(463,124,8),(481,23,26),(483,123,28),(487,141,32),(501,41,36),(508,24,3),(511,17,6),(512,66,7),(515,108,10),(521,58,16),(546,74,1),(547,115,2),(572,71,27),(591,43,36),(601,20,6),(602,69,7),(611,59,16),(629,105,34),(630,33,35),(665,107,30),(669,100,34),(681,44,36),(683,6,38),(686,86,1),(688,28,3),(691,21,6),(694,50,9),(696,23,11),(700,40,15),(715,113,30),(716,20,31),(719,104,34),(720,34,35),(725,61,40),(735,111,10),(736,18,11),(740,32,15),(744,139,19),(752,74,27),(773,4,38),(776,87,1),(778,26,3),(784,51,9),(786,24,11),(789,107,14),(790,41,15),(791,61,16),(793,16,18),(797,126,22),(799,98,24),(804,48,29),(805,114,30),(806,21,31),(808,69,33),(809,106,34),(813,13,38),(815,62,40),(822,72,7),(826,19,11),(829,103,14),(833,11,18),(837,122,22),(842,75,27),(861,45,36),(862,139,37),(866,88,1),(868,27,3),(870,158,5),(873,133,8),(874,52,9),(875,116,10),(876,25,11),(877,151,12),(879,108,14),(880,42,15),(881,62,16),(882,137,17),(883,17,18),(884,145,19),(887,127,22),(889,99,24),(894,49,29),(895,115,30),(896,22,31),(897,148,32),(898,70,33),(899,107,34),(900,37,35),(903,14,38),(905,63,40),(917,147,12),(923,12,18),(929,94,24),(943,9,38),(951,47,36),(953,2,38),(956,89,1),(958,29,3),(959,96,4),(960,159,5),(964,53,9),(965,117,10),(966,26,11),(967,152,12),(968,70,13),(969,109,14),(970,43,15),(971,63,16),(972,138,17),(973,18,18),(974,146,19),(975,57,20),(976,85,21),(977,128,22),(978,42,23),(979,100,24),(983,132,28),(984,50,29),(985,116,30),(986,23,31),(987,149,32),(988,71,33),(989,108,34),(990,38,35),(993,15,38),(994,141,39),(995,64,40),(997,123,2),(998,40,3),(1000,154,5),(1001,30,6),(1003,130,8),(1007,148,12),(1013,13,18),(1018,39,23),(1019,95,24),(1020,153,25),(1021,32,26),(1023,129,28),(1031,55,36),(1033,10,38),(1035,58,40),(1038,37,3),(1039,93,4),(1040,151,5),(1043,127,8),(1046,17,11),(1048,65,13),(1049,102,14),(1050,33,15),(1056,80,21),(1058,36,23),(1060,150,25),(1063,126,28),(1064,43,29),(1066,16,31),(1068,64,33),(1070,30,35),(1072,134,37),(1075,56,40),(1076,78,1),(1078,35,3),(1080,149,5),(1084,41,9),(1086,14,11),(1095,53,20),(1096,77,21),(1100,148,25),(1102,70,27),(1104,40,29),(1106,13,31),(1111,50,36),(1115,52,40),(1116,76,1),(1120,147,5),(1121,22,6),(1126,12,11),(1131,47,16),(1135,51,20),(1136,75,21),(1140,146,25),(1141,48,36),(1142,141,37),(1143,1,38),(1146,90,1),(1147,126,2),(1148,30,3),(1149,97,4),(1150,160,5),(1151,25,6),(1153,135,8),(1154,54,9),(1155,118,10),(1156,27,11),(1157,153,12),(1159,110,14),(1160,44,15),(1161,64,16),(1162,139,17),(1163,19,18),(1164,147,19),(1166,86,21),(1167,129,22),(1168,43,23),(1169,101,24),(1170,156,25),(1171,35,26),(1173,133,28),(1174,51,29),(1175,117,30),(1176,24,31),(1177,150,32),(1178,72,33),(1179,109,34),(1180,39,35),(1183,16,38),(1184,142,39),(1185,65,40),(1186,82,1),(1187,124,2),(1188,41,3),(1189,99,4),(1190,155,5),(1191,31,6),(1193,131,8),(1194,47,9),(1196,20,11),(1197,149,12),(1198,68,13),(1199,104,14),(1200,36,15),(1201,52,16),(1202,134,17),(1204,143,19),(1205,60,20),(1207,123,22),(1208,40,23),(1209,96,24),(1211,33,26),(1214,46,29),(1216,18,31),(1217,146,32),(1218,67,33),(1219,102,34),(1221,56,36),(1222,136,37),(1227,121,2),(1229,94,4),(1230,152,5),(1233,128,8),(1234,45,9),(1235,112,10),(1236,15,11),(1237,145,12),(1238,66,13),(1239,100,14),(1240,34,15),(1244,140,19),(1246,81,21),(1247,120,22),(1249,92,24),(1250,151,25),(1251,29,26),(1254,44,29),(1255,110,30),(1256,17,31),(1257,144,32),(1259,101,34),(1261,53,36),(1262,135,37),(1267,119,2),(1269,91,4),(1273,125,8),(1274,42,9),(1275,107,10),(1278,63,13),(1279,99,14),(1280,29,15),(1282,131,17),(1287,118,22),(1289,90,24),(1291,27,26),(1293,124,28),(1294,41,29),(1298,62,33),(1299,98,34),(1300,28,35),(1302,130,37),(1307,117,2),(1309,89,4),(1313,122,8),(1314,39,9),(1318,61,13),(1319,97,14),(1320,27,15),(1327,116,22),(1329,88,24),(1331,49,36),(1332,142,37),(1334,145,39),(1335,68,40),(1336,91,1),(1337,127,2),(1339,98,4),(1340,161,5),(1341,26,6),(1342,77,7),(1343,136,8),(1344,55,9),(1345,119,10),(1346,28,11),(1347,154,12),(1348,72,13),(1349,111,14),(1350,45,15),(1351,65,16),(1352,140,17),(1353,20,18),(1354,148,19),(1355,59,20),(1356,87,21),(1357,130,22),(1358,44,23),(1359,102,24),(1360,157,25),(1361,36,26),(1362,80,27),(1363,134,28),(1364,52,29),(1365,118,30),(1366,25,31),(1367,151,32),(1368,73,33),(1369,110,34),(1370,40,35),(1371,58,36),(1372,138,37),(1373,17,38),(1374,143,39),(1375,66,40),(1376,83,1),(1377,125,2),(1378,42,3),(1380,156,5),(1381,32,6),(1382,76,7),(1383,132,8),(1384,48,9),(1385,114,10),(1386,21,11),(1388,69,13),(1389,105,14),(1390,37,15),(1391,53,16),(1392,135,17),(1393,15,18),(1394,144,19),(1396,84,21),(1397,124,22),(1400,155,25),(1401,34,26),(1402,79,27),(1403,131,28),(1411,57,36),(1412,137,37),(1413,12,38),(1414,140,39),(1415,60,40),(1418,39,3),(1421,29,6),(1422,75,7),(1431,51,16),(1432,133,17),(1433,10,18),(1435,56,20),(1438,38,23),(1442,78,27),(1443,128,28),(1446,14,31),(1448,65,33),(1450,31,35),(1452,132,37),(1453,8,38),(1455,55,40),(1456,80,1),(1464,43,9),(1465,109,10),(1467,144,12),(1472,130,17),(1473,7,18),(1474,138,19),(1475,54,20),(1476,79,21),(1478,35,23),(1481,28,26),(1482,73,27),(1485,108,30),(1487,143,32),(1492,129,37),(1494,137,39),(1498,34,3),(1501,24,6),(1502,71,7),(1507,142,12),(1512,128,17),(1514,136,19),(1518,33,23),(1521,60,16),(1522,145,17),(1523,21,18),(1524,149,19),(1525,70,20),(1526,92,21),(1527,135,22),(1528,46,23),(1529,104,24),(1530,162,25),(1531,37,26),(1532,82,27),(1533,137,28),(1534,54,29),(1535,119,30),(1536,29,31),(1537,152,32),(1538,74,33),(1539,111,34),(1540,42,35),(1541,63,36),(1542,140,37),(1543,18,38),(1544,144,39),(1545,67,40),(1546,85,1),(1547,128,2),(1548,43,3),(1549,100,4),(1550,157,5),(1551,33,6),(1552,78,7),(1553,134,8),(1554,49,9),(1555,115,10),(1556,22,11),(1557,150,12),(1558,71,13),(1559,106,14),(1560,39,15),(1561,56,16),(1562,136,17),(1563,14,18),(1564,142,19),(1565,61,20),(1566,83,21),(1567,125,22),(1568,41,23),(1569,97,24),(1570,154,25),(1571,31,26),(1572,76,27),(1573,130,28),(1574,47,29),(1575,112,30),(1576,19,31),(1577,147,32),(1578,68,33),(1579,103,34),(1580,36,35),(1581,52,36),(1582,133,37),(1583,11,38),(1584,139,39),(1585,59,40),(1586,81,1),(1587,122,2),(1588,38,3),(1589,95,4),(1590,153,5),(1591,28,6),(1592,74,7),(1593,129,8),(1594,46,9),(1595,113,10),(1596,16,11),(1597,146,12),(1598,67,13),(1599,101,14),(1600,35,15),(1601,50,16),(1602,132,17),(1603,9,18),(1604,141,19),(1605,58,20),(1606,82,21),(1607,121,22),(1608,37,23),(1609,93,24),(1610,152,25),(1611,30,26),(1612,77,27),(1613,127,28),(1614,45,29),(1615,111,30),(1616,15,31),(1617,145,32),(1618,66,33),(1619,99,34),(1620,32,35),(1621,54,36),(1622,131,37),(1623,7,38),(1624,138,39),(1625,57,40),(1626,79,1),(1627,120,2),(1628,36,3),(1629,92,4),(1630,150,5),(1631,27,6),(1632,73,7),(1633,126,8),(1634,44,9),(1635,110,10),(1636,13,11),(1637,143,12),(1638,64,13),(1639,98,14),(1640,30,15),(1641,49,16),(1642,129,17),(1643,6,18),(1644,137,19),(1645,55,20),(1646,78,21),(1647,119,22),(1648,34,23),(1649,91,24),(1650,149,25),(1651,26,26),(1652,72,27),(1653,125,28),(1654,42,29),(1655,109,30),(1656,12,31),(1657,142,32),(1658,63,33),(1659,97,34),(1660,29,35),(1661,51,36),(1662,128,37),(1663,5,38),(1664,136,39),(1665,53,40),(1666,77,1),(1667,118,2),(1668,33,3),(1669,90,4),(1670,148,5),(1671,23,6),(1672,70,7),(1673,123,8),(1674,40,9),(1675,106,10),(1676,11,11),(1677,141,12),(1678,62,13),(1679,96,14),(1680,28,15),(1681,48,16),(1682,127,17),(1683,4,18),(1684,135,19),(1685,52,20),(1686,76,21),(1687,117,22),(1688,32,23),(1689,89,24),(1690,147,25),(1691,20,26),(1692,69,27),(1693,122,28),(1694,39,29),(1695,105,30),(1696,10,31),(1697,140,32),(1698,61,33),(1699,95,34),(1700,27,35),(1701,46,36),(1702,126,37),(1703,3,38),(1704,134,39),(1705,51,40),(1706,75,1),(1707,116,2),(1708,31,3),(1709,88,4),(1710,146,5),(1711,19,6),(1712,68,7),(1713,121,8),(1714,38,9),(1715,104,10),(1716,9,11),(1717,139,12),(1718,60,13),(1719,94,14),(1720,26,15),(1721,45,16),(1722,125,17),(1723,2,18),(1724,133,19),(1725,50,20),(1726,74,21),(1727,115,22),(1728,30,23),(1729,87,24),(1730,145,25);
/*!40000 ALTER TABLE `tb_aluno_turma` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_alunos`
--

DROP TABLE IF EXISTS `tb_alunos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_alunos` (
  `id_aluno` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `data_nascimento` date DEFAULT NULL,
  PRIMARY KEY (`id_aluno`)
) ENGINE=InnoDB AUTO_INCREMENT=237 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_alunos`
--

LOCK TABLES `tb_alunos` WRITE;
/*!40000 ALTER TABLE `tb_alunos` DISABLE KEYS */;
INSERT INTO `tb_alunos` VALUES (1,'Rick Blaine','2005-03-12'),(2,'Ilsa Lund','2004-07-25'),(3,'Dorothy Gale','2003-11-05'),(4,'Scarlett O’Hara','2002-01-18'),(5,'Rhett Butler','2005-09-30'),(6,'Atticus Finch','2004-06-22'),(7,'Norma Desmond','2003-02-14'),(8,'George Bailey','2002-12-01'),(9,'James Bond','2005-04-09'),(10,'Indiana Jones','2004-08-17'),(11,'Luke Skywalker','2003-05-23'),(12,'Princess Leia','2002-09-11'),(13,'Han Solo','2005-01-29'),(14,'Darth Vader','2004-03-07'),(15,'Obi-Wan Kenobi','2003-10-21'),(16,'Frodo Baggins','2002-07-02'),(17,'Samwise Gamgee','2005-06-15'),(18,'Gandalf','2004-12-19'),(19,'Aragorn','2003-08-27'),(20,'Legolas','2002-04-04'),(21,'Neo','2005-02-11'),(22,'Trinity','2004-09-13'),(23,'Morpheus','2003-12-30'),(24,'Vito Corleone','2002-05-08'),(25,'Michael Corleone','2005-07-19'),(26,'Sonny Corleone','2004-11-28'),(27,'Kay Adams','2003-01-16'),(28,'Tony Montana','2002-08-20'),(29,'Rocky Balboa','2005-10-02'),(30,'Adrian Pennino','2004-02-24'),(31,'Jack Dawson','2003-09-09'),(32,'Rose DeWitt Bukater','2002-03-03'),(33,'Jay Gatsby','2005-12-12'),(34,'Daisy Buchanan','2004-04-26'),(35,'Forrest Gump','2003-06-18'),(36,'Jenny Curran','2002-10-30'),(37,'Clarice Starling','2005-05-05'),(38,'Hannibal Lecter','2004-01-21'),(39,'Tyler Durden','2003-07-14'),(40,'The Narrator','2002-11-27'),(41,'Marty McFly','2005-03-08'),(42,'Doc Brown','2004-09-02'),(43,'Sarah Connor','2003-12-25'),(44,'John Connor','2002-06-06'),(45,'Ellen Ripley','2005-08-29'),(46,'The Terminator','2004-05-15'),(47,'Harry Potter','2003-02-02'),(48,'Hermione Granger','2002-09-19'),(49,'Ron Weasley','2005-11-11'),(50,'Severus Snape','2004-01-30'),(51,'Norman Bates','2005-03-12'),(52,'Marion Crane','2004-07-25'),(53,'Chief Brody','2003-11-05'),(54,'Quint','2002-01-18'),(55,'Ellen Brody','2005-09-30'),(56,'Clarence Oddbody','2004-06-22'),(57,'George McFly','2003-02-14'),(58,'Lorraine Baines','2002-12-01'),(59,'Biff Tannen','2005-04-09'),(60,'Tom Joad','2004-08-17'),(61,'Holly Golightly','2003-05-23'),(62,'Paul Varjak','2002-09-11'),(63,'Randle McMurphy','2005-01-29'),(64,'Nurse Ratched','2004-03-07'),(65,'Jack Torrance','2003-10-21'),(66,'Wendy Torrance','2002-07-02'),(67,'Danny Torrance','2005-06-15'),(68,'HAL 9000','2004-12-19'),(69,'Dave Bowman','2003-08-27'),(70,'Dr. Strangelove','2002-04-04'),(71,'Alex DeLarge','2005-02-11'),(72,'Willy Wonka','2004-09-13'),(73,'Charlie Bucket','2003-12-30'),(74,'Mary Poppins','2002-05-08'),(75,'Bert','2005-07-19'),(76,'Tony Stark','2004-11-28'),(77,'Steve Rogers','2003-01-16'),(78,'Natasha Romanoff','2002-08-20'),(79,'Bruce Banner','2005-10-02'),(80,'Thor Odinson','2004-02-24'),(81,'Peter Parker','2003-09-09'),(82,'Mary Jane Watson','2002-03-03'),(83,'Green Goblin','2005-12-12'),(84,'Dr. Octopus','2004-04-26'),(85,'Superman','2003-06-18'),(86,'Lois Lane','2002-10-30'),(87,'Lex Luthor','2005-05-05'),(88,'Batman','2004-01-21'),(89,'Robin','2003-07-14'),(90,'The Joker','2002-11-27'),(91,'Harvey Dent','2005-03-08'),(92,'Catwoman','2004-09-02'),(93,'Penguin','2003-12-25'),(94,'Riddler','2002-06-06'),(95,'Harley Quinn','2005-08-29'),(96,'Wonder Woman','2004-05-15'),(97,'Aquaman','2003-02-02'),(98,'Flash','2002-09-19'),(99,'Cyborg','2005-11-11'),(100,'Green Lantern','2004-01-30'),(101,'Rick Deckard','2005-03-12'),(102,'Rachael','2004-07-25'),(103,'Roy Batty','2003-11-05'),(104,'Pris','2002-01-18'),(105,'Deckard Jr.','2005-09-30'),(106,'Maximus Decimus Meridius','2004-06-22'),(107,'Commodus','2003-02-14'),(108,'Lucilla','2002-12-01'),(109,'Juba','2005-04-09'),(110,'Proximo','2004-08-17'),(111,'Tony Manero','2003-05-23'),(112,'Stephanie Mangano','2002-09-11'),(113,'Michael Myers','2005-01-29'),(114,'Laurie Strode','2004-03-07'),(115,'Dr. Loomis','2003-10-21'),(116,'Freddy Krueger','2002-07-02'),(117,'Nancy Thompson','2005-06-15'),(118,'Jason Voorhees','2004-12-19'),(119,'Pamela Voorhees','2003-08-27'),(120,'Tommy Jarvis','2002-04-04'),(121,'Marge Gunderson','2005-02-11'),(122,'Jerry Lundegaard','2004-09-13'),(123,'Carl Showalter','2003-12-30'),(124,'Gaear Grimsrud','2002-05-08'),(125,'Clarence Worley','2005-07-19'),(126,'Alabama Whitman','2004-11-28'),(127,'Vincent Vega','2003-01-16'),(128,'Jules Winnfield','2002-08-20'),(129,'Mia Wallace','2005-10-02'),(130,'Marsellus Wallace','2004-02-24'),(131,'Butch Coolidge','2003-09-09'),(132,'Pumpkin','2002-03-03'),(133,'Honey Bunny','2005-12-12'),(134,'Vincent Price','2004-04-26'),(135,'Nosferatu','2003-06-18'),(136,'Count Dracula','2002-10-30'),(137,'Mina Harker','2005-05-05'),(138,'Jonathan Harker','2004-01-21'),(139,'Van Helsing','2003-07-14'),(140,'Lucy Westenra','2002-11-27'),(141,'Frankenstein','2005-03-08'),(142,'The Monster','2004-09-02'),(143,'Elizabeth Lavenza','2003-12-25'),(144,'Henry Clerval','2002-06-06'),(145,'Dr. Pretorius','2005-08-29'),(146,'Bride of Frankenstein','2004-05-15'),(147,'King Kong','2003-02-02'),(148,'Ann Darrow','2002-09-19'),(149,'Carl Denham','2005-11-11'),(150,'Jack Driscoll','2004-01-30'),(151,'Dorothy Vallens','2005-03-12'),(152,'Jeffrey Beaumont','2004-07-25'),(153,'Sandy Williams','2003-11-05'),(154,'Frank Booth','2002-01-18'),(155,'Clarence Darrow','2005-09-30'),(156,'Rick Dalton','2004-06-22'),(157,'Cliff Booth','2003-02-14'),(158,'Sharon Tate','2002-12-01'),(159,'Bruce Lee','2005-04-09'),(160,'Charles Manson','2004-08-17'),(161,'Jake LaMotta','2003-05-23'),(162,'Joey LaMotta','2002-09-11'),(163,'Vickie LaMotta','2005-01-29'),(164,'Tommy DeVito','2004-03-07'),(165,'Henry Hill','2003-10-21'),(166,'Karen Hill','2002-07-02'),(167,'Jimmy Conway','2005-06-15'),(168,'Nicky Santoro','2004-12-19'),(169,'Sam Rothstein','2003-08-27'),(170,'Ginger McKenna','2002-04-04'),(171,'Tom Hagen','2005-02-11'),(172,'Connie Corleone','2004-09-13'),(173,'Apollonia Vitelli','2003-12-30'),(174,'Vincent Corleone','2002-05-08'),(175,'Don Altobello','2005-07-19'),(176,'Kay Scarpetta','2004-11-28'),(177,'Clarence Darby','2003-01-16'),(178,'Clyde Shelton','2002-08-20'),(179,'Nick Rice','2005-10-02'),(180,'Detective Dunnigan','2004-02-24'),(181,'George Smiley','2003-09-09'),(182,'Karla','2002-03-03'),(183,'Alec Leamas','2005-12-12'),(184,'James Jarrett','2004-04-26'),(185,'Sam Spade','2003-06-18'),(186,'Brigid O’Shaughnessy','2002-10-30'),(187,'Casper Gutman','2005-05-05'),(188,'Joel Cairo','2004-01-21'),(189,'Philip Marlowe','2003-07-14'),(190,'Vivian Rutledge','2002-11-27'),(191,'Eddie Valiant','2005-03-08'),(192,'Roger Rabbit','2004-09-02'),(193,'Jessica Rabbit','2003-12-25'),(194,'Judge Doom','2002-06-06'),(195,'Charles Foster Kane','2005-08-29'),(196,'Susan Alexander','2004-05-15'),(197,'Jedediah Leland','2003-02-02'),(198,'Mr. Bernstein','2002-09-19'),(199,'Emily Norton Kane','2005-11-11'),(200,'Jim Gettys','2004-01-30'),(201,'Rick O’Connell','2005-03-12'),(202,'Evelyn Carnahan','2004-07-25'),(203,'Imhotep','2003-11-05'),(204,'Ardeth Bay','2002-01-18'),(205,'Jonathan Carnahan','2005-09-30'),(206,'King Leonidas','2004-06-22'),(207,'Queen Gorgo','2003-02-14'),(208,'Dilios','2002-12-01'),(209,'Xerxes','2005-04-09'),(210,'Max Rockatansky','2004-08-17'),(211,'Imperator Furiosa','2003-05-23'),(212,'Nux','2002-09-11'),(213,'Immortan Joe','2005-01-29'),(214,'Thelma Dickinson','2004-03-07'),(215,'Louise Sawyer','2003-10-21'),(216,'J.D.','2002-07-02'),(217,'Clarence Boddicker','2005-06-15'),(218,'Alex Murphy','2004-12-19'),(219,'Anne Lewis','2003-08-27'),(220,'Dick Jones','2002-04-04'),(221,'Sarah Connor','2005-02-11'),(222,'Kyle Reese','2004-09-13'),(223,'T-800','2003-12-30'),(224,'T-1000','2002-05-08'),(225,'Edward Furlong','2005-07-19'),(226,'Ripley','2004-11-28'),(227,'Ash','2003-01-16'),(228,'Dallas','2002-08-20'),(229,'Lambert','2005-10-02'),(230,'Kane','2004-02-24'),(231,'Parker','2003-09-09'),(232,'Bishop','2002-03-03'),(233,'Newt','2005-12-12'),(234,'Hicks','2004-04-26'),(235,'Hudson','2003-06-18'),(236,'Burke','2002-10-30');
/*!40000 ALTER TABLE `tb_alunos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_cursos`
--

DROP TABLE IF EXISTS `tb_cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_cursos` (
  `id_curso` int(11) NOT NULL AUTO_INCREMENT,
  `sigla` varchar(10) NOT NULL,
  `nome_curso` varchar(150) NOT NULL,
  `carga_horaria` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_cursos`
--

LOCK TABLES `tb_cursos` WRITE;
/*!40000 ALTER TABLE `tb_cursos` DISABLE KEYS */;
INSERT INTO `tb_cursos` VALUES (1,'TI','Técnico em Informática',1200),(2,'TII','Técnico em Informática para Internet',1200),(3,'FE','Desenvolvedor Front-End',800),(4,'BE','Desenvolvedor Back-End',800),(5,'RD','Redes de Computadores',1000),(6,'MC','Manutenção de Computadores',600),(7,'ME','Manutenção Elétrica',600),(8,'ENF','Técnico em Enfermagem',1800),(9,'ADM','Administração',1000),(10,'SGT','Segurança do Trabalho',1200),(11,'DG','Design Gráfico',800),(12,'BD','Banco de Dados',800),(13,'AI','Inteligência Artificial',900),(14,'DS','Data Science',900),(15,'CC','Cibersegurança',1000),(16,'RH','Recursos Humanos',800),(17,'MK','Marketing Digital',700),(18,'LG','Logística',900),(19,'COZ','Cozinha Profissional',1000),(20,'EST','Estética e Beleza',1000);
/*!40000 ALTER TABLE `tb_cursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_docente_curso`
--

DROP TABLE IF EXISTS `tb_docente_curso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_docente_curso` (
  `id_docente_curso` int(11) NOT NULL AUTO_INCREMENT,
  `id_docente_fk` int(11) DEFAULT NULL,
  `id_curso_fk` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_docente_curso`),
  KEY `id_docente_fk` (`id_docente_fk`),
  KEY `id_curso_fk` (`id_curso_fk`),
  CONSTRAINT `tb_docente_curso_ibfk_1` FOREIGN KEY (`id_docente_fk`) REFERENCES `tb_docentes` (`id_docente`),
  CONSTRAINT `tb_docente_curso_ibfk_2` FOREIGN KEY (`id_curso_fk`) REFERENCES `tb_cursos` (`id_curso`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_docente_curso`
--

LOCK TABLES `tb_docente_curso` WRITE;
/*!40000 ALTER TABLE `tb_docente_curso` DISABLE KEYS */;
INSERT INTO `tb_docente_curso` VALUES (1,1,1),(2,1,2),(3,1,3),(4,2,6),(5,2,7),(6,3,8),(7,3,20),(8,4,10),(9,4,19),(10,5,1),(11,5,12),(12,5,14),(13,6,7),(14,6,18),(15,7,2),(16,7,3),(17,7,4),(18,8,5),(19,8,15),(20,9,8),(21,9,19),(22,10,10),(23,10,15),(24,11,9),(25,11,16),(26,11,17),(27,12,11),(28,12,13);
/*!40000 ALTER TABLE `tb_docente_curso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_docentes`
--

DROP TABLE IF EXISTS `tb_docentes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_docentes` (
  `id_docente` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `especialidade` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_docente`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_docentes`
--

LOCK TABLES `tb_docentes` WRITE;
/*!40000 ALTER TABLE `tb_docentes` DISABLE KEYS */;
INSERT INTO `tb_docentes` VALUES (1,'Clark Kent','Programação'),(2,'Bruce Wayne','Manutenção de Computadores'),(3,'Diana Prince','Enfermagem'),(4,'Barry Allen','Segurança do Trabalho'),(5,'Hal Jordan','Programação'),(6,'Arthur Curry','Manutenção Elétrica'),(7,'Peter Parker','Desenvolvimento Web'),(8,'Victor Stone','Redes de Computadores'),(9,'Robert Bruce Banner','Enfermagem'),(10,'Thor Odinson','Segurança do Trabalho'),(11,'Steve Rogers','Administração'),(12,'Virgil Hawkins','Design Gráfico');
/*!40000 ALTER TABLE `tb_docentes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_salas`
--

DROP TABLE IF EXISTS `tb_salas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_salas` (
  `id_sala` int(11) NOT NULL AUTO_INCREMENT,
  `numero_sala` varchar(10) NOT NULL,
  `capacidade` int(11) DEFAULT NULL,
  `tipo` enum('TEORICA','LABORATORIO') NOT NULL,
  `nome_sala` varchar(100) NOT NULL,
  PRIMARY KEY (`id_sala`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_salas`
--

LOCK TABLES `tb_salas` WRITE;
/*!40000 ALTER TABLE `tb_salas` DISABLE KEYS */;
INSERT INTO `tb_salas` VALUES (1,'1',40,'TEORICA','Sala Convencional'),(2,'2',30,'LABORATORIO','Laboratório de Estética'),(3,'3',40,'TEORICA','Sala Convencional'),(4,'4',35,'LABORATORIO','Laboratório de Informática'),(5,'5',35,'LABORATORIO','Laboratório de Informática'),(6,'6',25,'LABORATORIO','Laboratório de Hardware'),(7,'7',35,'LABORATORIO','Laboratório de Informática'),(8,'8',40,'TEORICA','Sala Convencional'),(9,'9',35,'LABORATORIO','Laboratório de Informática'),(10,'10',35,'LABORATORIO','Laboratório de Informática'),(11,'11',30,'LABORATORIO','Laboratório de Enfermagem'),(12,'12',40,'TEORICA','Sala Convencional'),(13,'13',30,'LABORATORIO','Sala Experimental'),(14,'14',40,'TEORICA','Sala Convencional'),(15,'15',40,'TEORICA','Sala Convencional'),(16,'16',40,'TEORICA','Sala Convencional'),(17,'17',40,'TEORICA','Sala Convencional'),(18,'18',40,'TEORICA','Sala Convencional');
/*!40000 ALTER TABLE `tb_salas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_turmas`
--

DROP TABLE IF EXISTS `tb_turmas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_turmas` (
  `id_turma` int(11) NOT NULL AUTO_INCREMENT,
  `sigla_turma` varchar(10) NOT NULL,
  `turno` enum('MANHA','TARDE','NOITE') NOT NULL,
  `data_inicio` date NOT NULL,
  `data_fim` date DEFAULT NULL,
  `id_curso_fk` int(11) DEFAULT NULL,
  `id_sala_fk` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_turma`),
  KEY `id_curso_fk` (`id_curso_fk`),
  KEY `id_sala_fk` (`id_sala_fk`),
  CONSTRAINT `tb_turmas_ibfk_1` FOREIGN KEY (`id_curso_fk`) REFERENCES `tb_cursos` (`id_curso`),
  CONSTRAINT `tb_turmas_ibfk_2` FOREIGN KEY (`id_sala_fk`) REFERENCES `tb_salas` (`id_sala`)
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_turmas`
--

LOCK TABLES `tb_turmas` WRITE;
/*!40000 ALTER TABLE `tb_turmas` DISABLE KEYS */;
INSERT INTO `tb_turmas` VALUES (1,'TI25','MANHA','2024-02-01','2024-12-15',1,4),(2,'TI26','TARDE','2024-08-01','2025-06-30',1,5),(3,'TI27','NOITE','2025-02-01','2025-12-15',1,7),(4,'TI28','MANHA','2023-02-01','2023-12-15',1,9),(5,'TI29','NOITE','2025-08-01','2026-06-30',1,10),(6,'TI30','MANHA','2024-02-01','2024-12-15',1,4),(7,'TI31','TARDE','2025-02-01','2025-12-15',1,5),(8,'TI32','NOITE','2023-02-01','2023-12-15',1,7),(9,'TII33','MANHA','2025-08-01','2026-06-30',2,9),(10,'TII34','NOITE','2024-08-01','2025-06-30',2,10),(11,'TII35','MANHA','2023-02-01','2023-12-15',2,4),(12,'TII36','TARDE','2024-08-01','2025-06-30',2,5),(13,'TII37','NOITE','2025-02-01','2025-12-15',2,7),(14,'TII38','MANHA','2022-02-01','2023-12-15',2,9),(15,'TII39','NOITE','2025-08-01','2026-06-30',2,10),(16,'TII40','TARDE','2024-02-01','2024-12-15',2,4),(17,'ENF01','MANHA','2023-02-01','2024-12-15',8,11),(18,'ENF02','TARDE','2024-08-01','2025-06-30',8,11),(19,'ENF03','NOITE','2025-02-01','2026-12-15',8,11),(20,'ENF04','MANHA','2022-02-01','2023-12-15',8,11),(21,'ENF05','NOITE','2025-08-01','2026-06-30',8,11),(22,'ENF06','TARDE','2024-02-01','2024-12-15',8,11),(23,'ENF07','MANHA','2025-02-01','2025-12-15',8,11),(24,'ENF08','NOITE','2023-02-01','2023-12-15',8,11),(25,'SGT01','MANHA','2024-02-01','2024-12-15',10,12),(26,'SGT02','TARDE','2025-02-01','2025-12-15',10,13),(27,'SGT03','NOITE','2023-02-01','2023-12-15',10,14),(28,'SGT04','MANHA','2025-08-01','2026-06-30',10,15),(29,'SGT05','NOITE','2024-08-01','2025-06-30',10,16),(30,'SGT06','MANHA','2023-02-01','2023-12-15',10,12),(31,'SGT07','TARDE','2024-08-01','2025-06-30',10,13),(32,'SGT08','NOITE','2025-02-01','2025-12-15',10,14),(33,'ADM01','MANHA','2024-02-01','2024-12-15',9,1),(34,'ADM02','TARDE','2025-02-01','2025-12-15',9,3),(35,'ADM03','NOITE','2023-02-01','2023-12-15',9,8),(36,'ADM04','MANHA','2025-08-01','2026-06-30',9,12),(37,'ADM05','NOITE','2024-08-01','2025-06-30',9,14),(38,'ADM06','MANHA','2023-02-01','2023-12-15',9,1),(39,'ADM07','TARDE','2024-08-01','2025-06-30',9,3),(40,'ADM08','NOITE','2025-02-01','2025-12-15',9,8),(41,'DG09','MANHA','2024-02-01','2024-12-15',11,2),(42,'DG10','TARDE','2025-02-01','2025-12-15',11,2),(43,'DG11','NOITE','2023-02-01','2023-12-15',11,2),(44,'DG12','MANHA','2025-08-01','2026-06-30',11,2),(45,'DG13','NOITE','2024-08-01','2025-06-30',11,2),(46,'FE05','MANHA','2023-02-01','2023-12-15',3,4),(47,'FE06','TARDE','2024-08-01','2025-06-30',3,5),(48,'FE07','NOITE','2025-02-01','2025-12-15',3,7),(49,'FE08','MANHA','2025-08-01','2026-06-30',3,9),(50,'FE09','NOITE','2024-08-01','2025-06-30',3,10),(51,'BE05','MANHA','2024-02-01','2024-12-15',4,4),(52,'BE06','TARDE','2025-02-01','2025-12-15',4,5),(53,'BE07','NOITE','2023-02-01','2023-12-15',4,7),(54,'BE08','MANHA','2025-08-01','2026-06-30',4,9),(55,'BE09','NOITE','2024-08-01','2025-06-30',4,10),(56,'RD04','MANHA','2024-02-01','2024-12-15',5,6),(57,'RD05','TARDE','2025-02-01','2025-12-15',5,6),(58,'RD06','NOITE','2023-02-01','2023-12-15',5,6),(59,'RD07','MANHA','2025-08-01','2026-06-30',5,6),(60,'RD08','NOITE','2024-08-01','2025-06-30',5,6),(61,'MC03','MANHA','2023-02-01','2023-12-15',6,6),(62,'MC04','TARDE','2024-08-01','2025-06-30',6,6),(63,'MC05','NOITE','2025-02-01','2025-12-15',6,6),(64,'MC06','MANHA','2025-08-01','2026-06-30',6,6),(65,'MC07','NOITE','2024-08-01','2025-06-30',6,6),(66,'ME02','MANHA','2024-02-01','2024-12-15',7,6),(67,'ME03','TARDE','2025-02-01','2025-12-15',7,6),(68,'ME04','NOITE','2023-02-01','2023-12-15',7,6),(69,'ME05','MANHA','2025-08-01','2026-06-30',7,6),(70,'ME06','NOITE','2024-08-01','2025-06-30',7,6),(71,'AI02','MANHA','2023-02-01','2023-12-15',13,13),(72,'AI03','TARDE','2024-08-01','2025-06-30',13,15),(73,'AI04','NOITE','2025-02-01','2025-12-15',13,16),(74,'AI05','MANHA','2025-08-01','2026-06-30',13,17),(75,'AI06','NOITE','2024-08-01','2025-06-30',13,18),(76,'DS02','MANHA','2024-02-01','2024-12-15',14,15),(77,'DS03','TARDE','2025-02-01','2025-12-15',14,16),(78,'DS04','NOITE','2023-02-01','2023-12-15',14,17),(79,'DS05','MANHA','2025-08-01','2026-06-30',14,18),(80,'DS06','NOITE','2024-08-01','2025-06-30',14,12);
/*!40000 ALTER TABLE `tb_turmas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'db_escola'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-10  1:35:21
