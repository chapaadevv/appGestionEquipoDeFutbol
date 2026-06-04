CREATE DATABASE  IF NOT EXISTS `club_futbol_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `club_futbol_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: club_futbol_db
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
-- Table structure for table `acta`
--

DROP TABLE IF EXISTS `acta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `acta` (
  `id_jugador` int NOT NULL,
  `id_partido` int NOT NULL,
  `gol` int DEFAULT '0',
  `tarjeta` varchar(50) DEFAULT NULL,
  `sustitucion` varchar(100) DEFAULT NULL,
  `incidencias` text,
  PRIMARY KEY (`id_jugador`,`id_partido`),
  KEY `fk_acta_partido` (`id_partido`),
  CONSTRAINT `fk_acta_jugador` FOREIGN KEY (`id_jugador`) REFERENCES `jugador` (`id_jugador`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_acta_partido` FOREIGN KEY (`id_partido`) REFERENCES `partido` (`id_partido`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `acta`
--

LOCK TABLES `acta` WRITE;
/*!40000 ALTER TABLE `acta` DISABLE KEYS */;
INSERT INTO `acta` VALUES (1,1,0,NULL,NULL,'Portería sin incidentes graves.'),(2,1,1,'Amarilla',NULL,'Gol de cabeza tras tiro de esquina.'),(3,2,0,NULL,NULL,'Partido limpio.'),(3,6,0,'Amarilla',NULL,'Mano deliberada en el área.'),(4,2,0,'Amarilla','Minuto 80 por Dorsal 14','Protestar una decisión arbitral.'),(5,2,0,NULL,NULL,'Capitaneó al equipo todo el juego.'),(5,6,1,NULL,NULL,'Gol de tiro libre directo.'),(6,3,2,NULL,NULL,'Jugador del partido.'),(7,1,1,NULL,'Minuto 75 por Dorsal 15','Molestias musculares leves.'),(7,6,2,NULL,NULL,'Doblete en la segunda mitad.'),(8,1,0,'Roja',NULL,'Doble amonestación por falta táctica.'),(9,3,1,NULL,NULL,'Asistencia y gol por la banda derecha.'),(10,5,0,NULL,'Minuto 60','Cambio táctico.'),(11,4,0,NULL,NULL,'Destacada actuación bajo palos.'),(12,4,1,NULL,NULL,'Penalti ejecutado con éxito.'),(13,2,0,NULL,NULL,'Buen despliegue físico.'),(14,3,0,'Amarilla',NULL,'Falta reiterada en medio campo.'),(15,3,2,NULL,NULL,'Marcó los dos goles de su escuadra.'),(16,5,0,'Amarilla',NULL,'Frenó un contraataque peligroso.'),(18,4,1,NULL,NULL,'Velocidad desbordante por banda.');
/*!40000 ALTER TABLE `acta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alineacion`
--

DROP TABLE IF EXISTS `alineacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `alineacion` (
  `id_equipo` int NOT NULL,
  `id_jugador` int NOT NULL,
  `id_partido` int NOT NULL,
  PRIMARY KEY (`id_equipo`,`id_jugador`,`id_partido`),
  KEY `fk_ali_jugador` (`id_jugador`),
  KEY `fk_ali_partido` (`id_partido`),
  CONSTRAINT `fk_ali_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ali_jugador` FOREIGN KEY (`id_jugador`) REFERENCES `jugador` (`id_jugador`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ali_partido` FOREIGN KEY (`id_partido`) REFERENCES `partido` (`id_partido`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alineacion`
--

LOCK TABLES `alineacion` WRITE;
/*!40000 ALTER TABLE `alineacion` DISABLE KEYS */;
INSERT INTO `alineacion` VALUES (1,1,1),(1,1,5),(1,2,1),(5,3,2),(5,4,2),(5,5,2),(5,5,6),(8,6,3),(3,7,1),(3,7,6),(3,8,1),(8,9,3),(14,10,5),(10,11,4),(11,12,4),(7,13,2),(9,14,3),(9,15,3),(1,16,5),(10,18,4);
/*!40000 ALTER TABLE `alineacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `club`
--

DROP TABLE IF EXISTS `club`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `club` (
  `id_club` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `ciudad` varchar(100) DEFAULT NULL,
  `fecha_fundacion` date DEFAULT NULL,
  PRIMARY KEY (`id_club`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `club`
--

LOCK TABLES `club` WRITE;
/*!40000 ALTER TABLE `club` DISABLE KEYS */;
INSERT INTO `club` VALUES (1,'Real Club Victoria','Madrid','1920-03-15'),(2,'Atlético Metropolitano','Madrid','1947-04-26'),(3,'FC Ciudad Condal','Barcelona','1899-11-29'),(4,'Unión Deportiva Turia','Valencia','1919-03-18'),(5,'Sevilla Imperial CF','Sevilla','1905-10-14'),(6,'Real Betis Olimpo','Sevilla','1907-09-12'),(7,'Athletic Club de las Canteras','Bilbao','1898-01-01'),(8,'Real Sociedad del Norte','San Sebastián','1909-09-07'),(9,'Deportivo Hércules','Alicante','1922-10-22'),(10,'Málaga Costa de la Luz','Málaga','1948-05-25'),(11,'Real Club Celta Atlántico','Vigo','1923-08-23'),(12,'Deportivo Brigantium','A Coruña','1906-03-02'),(13,'Real Zaragoza Continental','Zaragoza','1932-03-18'),(14,'Real Mallorca Marítimo','Palma','1916-03-05'),(15,'Osasuna Foral','Pamplona','1920-10-24'),(16,'Unión Deportiva Las Palmas Insular','Las Palmas','1949-08-22'),(17,'Tenerife Archipiélago','Santa Cruz','1922-11-21'),(18,'Real Valladolid Pucela','Valladolid','1928-06-20'),(19,'Rayo Vallecano Obrero','Madrid','1924-05-29'),(20,'Getafe Azulón','Getafe','1983-02-24');
/*!40000 ALTER TABLE `club` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `directivo`
--

DROP TABLE IF EXISTS `directivo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `directivo` (
  `id_directivo` int NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `cargo` varchar(50) DEFAULT NULL,
  `id_club` int NOT NULL,
  PRIMARY KEY (`id_directivo`),
  KEY `fk_directivo_club` (`id_club`),
  CONSTRAINT `fk_directivo_club` FOREIGN KEY (`id_club`) REFERENCES `club` (`id_club`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `directivo`
--

LOCK TABLES `directivo` WRITE;
/*!40000 ALTER TABLE `directivo` DISABLE KEYS */;
INSERT INTO `directivo` VALUES (1,'Florentino','Pérez Gómez','601111111','Presidente',1),(2,'José María','Álvarez del Manzano','602222222','Vicepresidente',1),(3,'Enrique','Cerezo Torres','603333333','Presidente',2),(4,'Joan','Laporta Estruch','604444444','Presidente',3),(5,'Rafa','Yuste Abel','605555555','Vicepresidente Deportivo',3),(6,'Layhoon','Chan','606666666','Presidenta Ejecutiva',4),(7,'José','Castro Carmona','607777777','Presidente',5),(8,'Monchi','Rodríguez Verdejo','608888888','Director General',5),(9,'Ángel','Haro García','609999999','Presidente',6),(10,'Jon','Uriarte Uranga','610101010','Presidente',7),(11,'Jokin','Aperribay Bedialauneta','611111111','Presidente',8),(12,'Roberto','Carlos Ortiz','612121212','Director Institucional',9),(13,'Carlos','Mouriño Atanes','613131313','Presidente de Honor',11),(14,'Marián','Mouriño Terrazo','614141414','Presidenta',11),(15,'Antonio','Couceiro Méndez','615151515','Presidente',12),(16,'Jorge','Mas Santos','616161616','Presidente Ejecutivo',13),(17,'Andy','Kohlberg','617171717','Presidente',14),(18,'Luis','Sabaté Alfonso','618181818','Director de Negocio',15),(19,'Raúl','Martín Presa','619191919','Presidente',19),(20,'Ángel','Torres Sánchez','620202020','Presidente',20);
/*!40000 ALTER TABLE `directivo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entrenador`
--

DROP TABLE IF EXISTS `entrenador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrenador` (
  `id_entrenador` int NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_entrenador`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entrenador`
--

LOCK TABLES `entrenador` WRITE;
/*!40000 ALTER TABLE `entrenador` DISABLE KEYS */;
INSERT INTO `entrenador` VALUES (1,'Vicente','del Bosque González','621111111'),(2,'Luis','Aragonés Suárez','622222222'),(3,'Pep','Guardiola Sala','623333333'),(4,'Diego','Simeone González','624444444'),(5,'Carlo','Ancelotti','625555555'),(6,'Luis','Enrique Martínez','626666666'),(7,'Ernesto','Valverde Tejedor','627777777'),(8,'Imanol','Alguacil Barrenetxea','628628628'),(9,'Manuel','Pellegrini Ripamonti','629629629'),(10,'José','Luis Mendilibar','630303030'),(11,'Marcelino','García Toral','631313131'),(12,'Xavi','García Pimienta','632323232'),(13,'Rubén','Baraja Vegas','633333333'),(14,'Michel','Sánchez Muñoz','634343434'),(15,'Jagoba','Arrasate Elustondo','635353535'),(16,'Quique','Sánchez Flores','636363636'),(17,'Paco','Jémez Martín','637373737'),(18,'Pepe','Mel Pérez','638383838'),(19,'Javi','Calleja Revilla','639393939'),(20,'Claudio','Giráldez González','640404040');
/*!40000 ALTER TABLE `entrenador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `entrenador_equipo`
--

DROP TABLE IF EXISTS `entrenador_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entrenador_equipo` (
  `id_entrenador` int NOT NULL,
  `id_equipo` int NOT NULL,
  PRIMARY KEY (`id_entrenador`,`id_equipo`),
  KEY `fk_enteqi_equipo` (`id_equipo`),
  CONSTRAINT `fk_enteqi_entrenador` FOREIGN KEY (`id_entrenador`) REFERENCES `entrenador` (`id_entrenador`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_enteqi_equipo` FOREIGN KEY (`id_equipo`) REFERENCES `equipo` (`id_equipo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entrenador_equipo`
--

LOCK TABLES `entrenador_equipo` WRITE;
/*!40000 ALTER TABLE `entrenador_equipo` DISABLE KEYS */;
INSERT INTO `entrenador_equipo` VALUES (1,1),(5,1),(2,2),(4,3),(11,4),(3,5),(6,6),(13,7),(10,8),(9,9),(7,10),(8,11),(14,12),(12,13),(20,14),(19,15),(18,16),(15,18),(17,19),(16,20);
/*!40000 ALTER TABLE `entrenador_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipo`
--

DROP TABLE IF EXISTS `equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipo` (
  `id_equipo` int NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `categoria` varchar(50) DEFAULT NULL,
  `id_club` int NOT NULL,
  PRIMARY KEY (`id_equipo`),
  KEY `fk_equipo_club` (`id_club`),
  CONSTRAINT `fk_equipo_club` FOREIGN KEY (`id_club`) REFERENCES `club` (`id_club`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipo`
--

LOCK TABLES `equipo` WRITE;
/*!40000 ALTER TABLE `equipo` DISABLE KEYS */;
INSERT INTO `equipo` VALUES (1,'Real Club Victoria A','Primera División',1),(2,'Real Club Victoria B','Segunda División',1),(3,'Atlético Metropolitano A','Primera División',2),(4,'Atlético Metropolitano B','Primera RFEF',2),(5,'FC Ciudad Condal A','Primera División',3),(6,'FC Ciudad Condal B','Primera RFEF',3),(7,'Unión Deportiva Turia A','Primera División',4),(8,'Sevilla Imperial CF A','Primera División',5),(9,'Real Betis Olimpo A','Primera División',6),(10,'Athletic Club Canteras A','Primera División',7),(11,'Real Sociedad Norte A','Primera División',8),(12,'Deportivo Hércules A','Segunda RFEF',9),(13,'Málaga Costa Luz A','Primera RFEF',10),(14,'Celta Atlántico A','Primera División',11),(15,'Deportivo Brigantium A','Primera RFEF',12),(16,'Real Zaragoza A','Segunda División',13),(17,'Real Mallorca A','Primera División',14),(18,'Osasuna Foral A','Primera División',15),(19,'Rayo Vallecano Obrero A','Primera División',19),(20,'Getafe Azulón A','Primera División',20);
/*!40000 ALTER TABLE `equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `familiar`
--

DROP TABLE IF EXISTS `familiar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `familiar` (
  `id_familiar` int NOT NULL,
  `dni` varchar(20) DEFAULT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellido1` varchar(50) DEFAULT NULL,
  `apellido2` varchar(50) DEFAULT NULL,
  `parentesco` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_familiar`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `familiar`
--

LOCK TABLES `familiar` WRITE;
/*!40000 ALTER TABLE `familiar` DISABLE KEYS */;
INSERT INTO `familiar` VALUES (1,'12345678A','María Del Carmen','Fernández','González','Madre'),(2,'23456789B','José Manuel','Casillas','Fernández','Padre'),(3,'34567890C','Pilar','García','Ramos','Madre'),(4,'45678901D','Joan','Piqué','Rovira','Padre'),(5,'56789012E','Montserrat','Bernabéu','Guitart','Madre'),(6,'67890123F','José Antonio','Iniesta','Luján','Padre'),(7,'78901234G','Joaquín','Hernández','Creus','Padre'),(8,'89012345H','Ana María','Sánchez','Villa','Madre'),(9,'90123456I','José','Torres','Sanz','Padre'),(10,'01234567J','Beatriz','Resurrección','Merodio','Madre'),(11,'11223344K','Mariano','Navas','Jesús','Padre'),(12,'22334455L','María','Juncal','Aspas','Madre'),(13,'33445566M','Marcos','Simón','Mendibil','Padre'),(14,'44556677N','Ainhoa','Ugarte','Oyarzabal','Madre'),(15,'55667788O','Fernando','González','López','Padre'),(16,'66778899P','Pablo','Páez','Gavira','Padre'),(17,'77889900Q','Alfonso','Morata','Martín','Padre'),(18,'88990011R','Mariano','Carvajal','Ramos','Padre'),(19,'99001122S','María','Williams','Arthuer','Madre'),(20,'10203040T','Marta','Olmo','Carvajal','Madre');
/*!40000 ALTER TABLE `familiar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `familiar_jugador`
--

DROP TABLE IF EXISTS `familiar_jugador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `familiar_jugador` (
  `id_familiar` int NOT NULL,
  `id_jugador` int NOT NULL,
  PRIMARY KEY (`id_familiar`,`id_jugador`),
  KEY `fk_famjug_jugador` (`id_jugador`),
  CONSTRAINT `fk_famjug_familiar` FOREIGN KEY (`id_familiar`) REFERENCES `familiar` (`id_familiar`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_famjug_jugador` FOREIGN KEY (`id_jugador`) REFERENCES `jugador` (`id_jugador`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `familiar_jugador`
--

LOCK TABLES `familiar_jugador` WRITE;
/*!40000 ALTER TABLE `familiar_jugador` DISABLE KEYS */;
INSERT INTO `familiar_jugador` VALUES (1,1),(2,1),(3,2),(4,3),(5,3),(6,4),(7,5),(8,6),(9,7),(10,8),(11,9),(12,10),(13,11),(14,12),(15,13),(16,14),(17,15),(18,16),(19,18),(20,19);
/*!40000 ALTER TABLE `familiar_jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jugador`
--

DROP TABLE IF EXISTS `jugador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jugador` (
  `id_jugador` int NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellidos` varchar(100) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `dorsal` int DEFAULT NULL,
  `posicion` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_jugador`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jugador`
--

LOCK TABLES `jugador` WRITE;
/*!40000 ALTER TABLE `jugador` DISABLE KEYS */;
INSERT INTO `jugador` VALUES (1,'Iker','Casillas Fernández','1981-05-20',1,'Portero'),(2,'Sergio','Ramos García','1986-03-30',4,'Defensa'),(3,'Gerard','Piqué Bernabéu','1987-02-02',3,'Defensa'),(4,'Andrés','Iniesta Luján','1984-05-11',8,'Centrocampista'),(5,'Xavi','Hernández Creus','1980-01-25',6,'Centrocampista'),(6,'David','Villa Sánchez','1981-12-03',7,'Delantero'),(7,'Fernando','Torres Sanz','1984-03-20',9,'Delantero'),(8,'Koke','Resurrección Merodio','1992-01-08',6,'Centrocampista'),(9,'Jesús','Navas González','1985-11-21',16,'Defensa'),(10,'Iago','Aspas Juncal','1987-08-01',10,'Delantero'),(11,'Unai','Simón Mendibil','1997-06-11',1,'Portero'),(12,'Mikel','Oyarzabal Ugarte','1997-04-21',21,'Delantero'),(13,'Pedri','González López','2002-11-25',8,'Centrocampista'),(14,'Gavi','Páez Gavira','2004-08-05',6,'Centrocampista'),(15,'Álvaro','Morata Martín','1992-10-23',19,'Delantero'),(16,'Dani','Carvajal Ramos','1992-01-11',2,'Defensa'),(17,'Marcos','Llorente Moreno','1995-01-30',14,'Centrocampista'),(18,'Nico','Williams Arthuer','2002-07-12',11,'Delantero'),(19,'Dani','Olmo Carvajal','1998-05-07',10,'Centrocampista'),(20,'Pau','Torres Rosario','1997-01-16',4,'Defensa');
/*!40000 ALTER TABLE `jugador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `partido`
--

DROP TABLE IF EXISTS `partido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `partido` (
  `id_partido` int NOT NULL,
  `fecha` date DEFAULT NULL,
  `hora` time DEFAULT NULL,
  `goles_local` int DEFAULT '0',
  `goles_visitante` int DEFAULT '0',
  `id_equipo_local` int NOT NULL,
  `id_equipo_visitante` int NOT NULL,
  PRIMARY KEY (`id_partido`),
  KEY `fk_partido_local` (`id_equipo_local`),
  KEY `fk_partido_visitante` (`id_equipo_visitante`),
  CONSTRAINT `fk_partido_local` FOREIGN KEY (`id_equipo_local`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_partido_visitante` FOREIGN KEY (`id_equipo_visitante`) REFERENCES `equipo` (`id_equipo`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `partido`
--

LOCK TABLES `partido` WRITE;
/*!40000 ALTER TABLE `partido` DISABLE KEYS */;
INSERT INTO `partido` VALUES (1,'2026-01-10','21:00:00',2,1,1,3),(2,'2026-01-11','18:30:00',0,0,5,7),(3,'2026-01-17','16:15:00',3,2,8,9),(4,'2026-01-18','21:00:00',1,1,10,11),(5,'2026-01-24','14:00:00',0,2,14,1),(6,'2026-01-25','18:30:00',4,1,3,5),(7,'2026-01-31','21:00:00',2,2,7,8),(8,'2026-02-01','16:15:00',1,0,9,10),(9,'2026-02-07','18:30:00',0,3,11,3),(10,'2026-02-08','21:00:00',2,1,17,18),(11,'2026-02-14','16:15:00',1,1,19,20),(12,'2026-02-15','18:30:00',0,2,2,4),(13,'2026-02-21','21:00:00',3,0,5,1),(14,'2026-02-22','14:00:00',1,2,13,15),(15,'2026-02-28','16:15:00',2,1,16,12),(16,'2026-03-01','18:30:00',0,0,6,4),(17,'2026-03-07','21:00:00',1,2,3,17),(18,'2026-03-08','16:15:00',4,2,18,19),(19,'2026-03-14','18:30:00',1,0,20,14),(20,'2026-03-15','21:00:00',2,3,7,5);
/*!40000 ALTER TABLE `partido` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-29 12:30:19
