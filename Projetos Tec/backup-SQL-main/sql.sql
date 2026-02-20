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
-- Table structure for table `PESSOA_JURIDICA`
--

DROP TABLE IF EXISTS `PESSOA_JURIDICA`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PESSOA_JURIDICA` (
  `cod_cliente` int NOT NULL,
  `CNPJ` varchar(20) NOT NULL,
  `ie` varchar(20) NOT NULL,
  PRIMARY KEY (`cod_cliente`),
  CONSTRAINT `fk_pj_cliente` FOREIGN KEY (`cod_cliente`) REFERENCES `Tb_CLIENTE` (`cod_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PESSOA_JURIDICA`
--

LOCK TABLES `PESSOA_JURIDICA` WRITE;
/*!40000 ALTER TABLE `PESSOA_JURIDICA` DISABLE KEYS */;
INSERT INTO `PESSOA_JURIDICA` VALUES (1,'856245369916','322809161990'),(2,'856245369915','157809161990'),(3,'856245369914','432809161990'),(4,'856245369913','765809161990'),(5,'856245369912','98809161990');
/*!40000 ALTER TABLE `PESSOA_JURIDICA` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tb_CLIENTE`
--

DROP TABLE IF EXISTS `Tb_CLIENTE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tb_CLIENTE` (
  `cod_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `telefone_1` varchar(14) DEFAULT NULL,
  `telefone_2` varchar(14) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `rua` varchar(50) NOT NULL,
  `bairro` varchar(50) NOT NULL,
  `cidade` varchar(15) NOT NULL,
  `estado` varchar(10) NOT NULL,
  PRIMARY KEY (`cod_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tb_CLIENTE`
--

LOCK TABLES `Tb_CLIENTE` WRITE;
/*!40000 ALTER TABLE `Tb_CLIENTE` DISABLE KEYS */;
INSERT INTO `Tb_CLIENTE` VALUES (1,'Ana Paula Silva','439898989898','439889898888','anasilva@email.com','Rua holinda ferreira','bandeirantes','Londrina','PR'),(2,'José Leite da Silva','439898932898','439889891288','jose@email.com','Rua Belo Horizonte','Tokyo','São Paulo','SP'),(3,'Carlos Eduardo Silva','439898912898',NULL,'carlos@email.com','Rua Achiro Kawasaki','bandeirantes','Niterói','RJ'),(4,'Ednaldo Pereira Silva','439438989898','439889898988','ednaldo@email.com','Rua Das Flores','Industrial','Salvador','AC'),(5,'Pedro Olimpico Silva','43998987898',NULL,'pedro@email.com','Rua Av Ipiranga ','Bela Vista','Recife','AM');
/*!40000 ALTER TABLE `Tb_CLIENTE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tb_ESTOQUE`
--

DROP TABLE IF EXISTS `Tb_ESTOQUE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tb_ESTOQUE` (
  `cod_livro` int NOT NULL,
  `qtb_estoque` int NOT NULL,
  PRIMARY KEY (`cod_livro`),
  CONSTRAINT `fk_estoque_livro` FOREIGN KEY (`cod_livro`) REFERENCES `tb_LIVRO` (`cod_livro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tb_ESTOQUE`
--

LOCK TABLES `Tb_ESTOQUE` WRITE;
/*!40000 ALTER TABLE `Tb_ESTOQUE` DISABLE KEYS */;
INSERT INTO `Tb_ESTOQUE` VALUES (1,50),(2,40),(3,30),(4,20),(5,10);
/*!40000 ALTER TABLE `Tb_ESTOQUE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tb_ITEM_PEDIDO`
--

DROP TABLE IF EXISTS `Tb_ITEM_PEDIDO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tb_ITEM_PEDIDO` (
  `cod_pedido` int NOT NULL,
  `cod_livro` int NOT NULL,
  `Tb_PEDIDO` int NOT NULL,
  `valor_item` decimal(10,2) NOT NULL,
  PRIMARY KEY (`cod_pedido`,`cod_livro`),
  KEY `fk_item_livro` (`cod_livro`),
  CONSTRAINT `fk_item_livro` FOREIGN KEY (`cod_livro`) REFERENCES `tb_LIVRO` (`cod_livro`),
  CONSTRAINT `fk_item_pedido` FOREIGN KEY (`cod_pedido`) REFERENCES `Tb_PEDIDO` (`cod_pedido`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tb_ITEM_PEDIDO`
--

LOCK TABLES `Tb_ITEM_PEDIDO` WRITE;
/*!40000 ALTER TABLE `Tb_ITEM_PEDIDO` DISABLE KEYS */;
INSERT INTO `Tb_ITEM_PEDIDO` VALUES (1,1,1,29.90),(2,2,1,56.90),(3,3,1,23.55),(4,4,1,54.99),(5,5,1,12.90);
/*!40000 ALTER TABLE `Tb_ITEM_PEDIDO` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tb_PEDIDO`
--

DROP TABLE IF EXISTS `Tb_PEDIDO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tb_PEDIDO` (
  `cod_pedido` int NOT NULL AUTO_INCREMENT,
  `data` date NOT NULL,
  `valor_pedido` decimal(10,2) NOT NULL,
  `cod_cliente` int NOT NULL,
  PRIMARY KEY (`cod_pedido`),
  KEY `fk_pedido_cliente` (`cod_cliente`),
  CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`cod_cliente`) REFERENCES `Tb_CLIENTE` (`cod_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tb_PEDIDO`
--

LOCK TABLES `Tb_PEDIDO` WRITE;
/*!40000 ALTER TABLE `Tb_PEDIDO` DISABLE KEYS */;
INSERT INTO `Tb_PEDIDO` VALUES (1,'2024-04-27',29.90,1),(2,'2008-11-29',29.99,2),(3,'2020-03-18',50.00,3),(4,'2023-02-12',30.00,4),(5,'2025-01-15',22.99,5);
/*!40000 ALTER TABLE `Tb_PEDIDO` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Tb_PESSOA_FISICA`
--

DROP TABLE IF EXISTS `Tb_PESSOA_FISICA`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Tb_PESSOA_FISICA` (
  `cod_cliente` int NOT NULL,
  `CPF` varchar(15) NOT NULL,
  `rg` varchar(15) NOT NULL,
  PRIMARY KEY (`cod_cliente`),
  CONSTRAINT `fk_pf_cliente` FOREIGN KEY (`cod_cliente`) REFERENCES `Tb_CLIENTE` (`cod_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Tb_PESSOA_FISICA`
--

LOCK TABLES `Tb_PESSOA_FISICA` WRITE;
/*!40000 ALTER TABLE `Tb_PESSOA_FISICA` DISABLE KEYS */;
INSERT INTO `Tb_PESSOA_FISICA` VALUES (1,'579283565','16108828'),(2,'444283379','17108828'),(3,'762283379','18108828'),(4,'456283379','19108828'),(5,'157283379','20108828');
/*!40000 ALTER TABLE `Tb_PESSOA_FISICA` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_EDITORA`
--

DROP TABLE IF EXISTS `tb_EDITORA`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tb_EDITORA` (
  `cod_editora` int NOT NULL AUTO_INCREMENT,
  `telefone1` varchar(14) NOT NULL,
  `telefone2` varchar(14) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `nome_contato` varchar(50) NOT NULL,
  PRIMARY KEY (`cod_editora`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_EDITORA`
--

LOCK TABLES `tb_EDITORA` WRITE;
/*!40000 ALTER TABLE `tb_EDITORA` DISABLE KEYS */;
INSERT INTO `tb_EDITORA` VALUES (1,'439887654321','435678901234','editorinha@email.com','ruti_katala'),(2,'439887653221','435678901223','ikaro@email.com','íkaro_katala'),(3,'439887654321','435678901212','borracha@email.com','borracha_katala'),(4,'439887655421','435678901267','tinta@email.com','tinta_katala'),(5,'439887657621','435678901289','lucas@email.com','lucas_katala');
/*!40000 ALTER TABLE `tb_EDITORA` ENABLE KEYS */;
UNLOCK TABLES;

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

-- Dump completed on 2025-10-10 11:48:58
