-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: basedatosintegrador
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
-- Table structure for table `historia_semilla`
--

DROP TABLE IF EXISTS `historia_semilla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historia_semilla` (
  `id_historia_semilla` int NOT NULL AUTO_INCREMENT,
  `detalle` text NOT NULL,
  PRIMARY KEY (`id_historia_semilla`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historia_semilla`
--

LOCK TABLES `historia_semilla` WRITE;
/*!40000 ALTER TABLE `historia_semilla` DISABLE KEYS */;
INSERT INTO `historia_semilla` VALUES (1,'Paciente con antecedentes de hipertensión. Se indica control mensual.'),(2,'Paciente sin antecedentes relevantes. Se realiza chequeo general.'),(3,'Paciente con cefalea persistente. Se solicita resonancia magnética.'),(4,'Paciente con dolor abdominal. Se indica ecografía.'),(5,'Paciente con alergia estacional. Se prescribe antihistamínico.'),(6,'Paciente post cirugía. Se realiza seguimiento clínico.'),(7,'Paciente pediátrico. Se indica vacunación y control nutricional.'),(8,'Paciente con fiebre sin causa aparente. Se solicita laboratorio.'),(9,'Paciente con dolor lumbar. Se prescribe antiinflamatorio.'),(10,'Paciente con antecedentes de diabetes. Se indica control endocrinológico.');
/*!40000 ALTER TABLE `historia_semilla` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-18 14:17:14
