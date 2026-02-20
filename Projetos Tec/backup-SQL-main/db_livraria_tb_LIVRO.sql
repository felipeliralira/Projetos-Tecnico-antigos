-- MySQL dump 10.13  Distrib 8.0.33, for Linux (x86_64)
--
-- Host: localhost    Database: db_livraria
-- ------------------------------------------------------
-- Server version	8.0.33-0ubuntu0.20.04.2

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
-- Table structure for table `tb_LIVRO`
--

DROP TABLE IF EXISTS `tb_LIVRO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_LIVRO` (
  `cod_livro` int NOT NULL AUTO_INCREMENT,
  `valor` decimal(10,2) NOT NULL,
  `ano_publicacao` int NOT NULL,
  `categoria` varchar(25) NOT NULL,
  `titulo` varchar(50) NOT NULL,
  `isbn` int NOT NULL,
  `autor` varchar(25) NOT NULL,
  `cod_editora` int NOT NULL,
  PRIMARY KEY (`cod_livro`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_LIVRO`
--

LOCK TABLES `tb_LIVRO` WRITE;
/*!40000 ALTER TABLE `tb_LIVRO` DISABLE KEYS */;
INSERT INTO `tb_LIVRO` VALUES (1,12.60,2025,'ficção','O ikaro e a ikara',-147451,'jose da silva',1),(2,50.00,2024,'Terror','proibido celular',-122997,'bigodi da silva',2),(3,29.99,2023,'Comédia','na escola do terror',-132272,'eduardo da silva',3),(4,43.50,2022,'Aventura','o encontro dos irmaos',-154061,'klen da silva',4),(5,25.89,2020,'Romance','vingadores',-188773,'xamã da silva',5);
/*!40000 ALTER TABLE `tb_LIVRO` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-10 11:50:02
