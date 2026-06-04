-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema club_futbol_db
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema club_futbol_db
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `club_futbol_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `club_futbol_db` ;

-- -----------------------------------------------------
-- Table `club_futbol_db`.`jugador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`jugador` (
  `id_jugador` INT NOT NULL,
  `nombre` VARCHAR(50) NULL DEFAULT NULL,
  `apellidos` VARCHAR(100) NULL DEFAULT NULL,
  `fecha_nacimiento` DATE NULL DEFAULT NULL,
  `dorsal` INT NULL DEFAULT NULL,
  `posicion` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`id_jugador`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`club`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`club` (
  `id_club` INT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `ciudad` VARCHAR(100) NULL DEFAULT NULL,
  `fecha_fundacion` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`id_club`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`equipo`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`equipo` (
  `id_equipo` INT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `categoria` VARCHAR(50) NULL DEFAULT NULL,
  `id_club` INT NOT NULL,
  PRIMARY KEY (`id_equipo`),
  INDEX `fk_equipo_club` (`id_club` ASC) VISIBLE,
  CONSTRAINT `fk_equipo_club`
    FOREIGN KEY (`id_club`)
    REFERENCES `club_futbol_db`.`club` (`id_club`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`partido`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`partido` (
  `id_partido` INT NOT NULL,
  `fecha` DATE NULL DEFAULT NULL,
  `hora` TIME NULL DEFAULT NULL,
  `goles_local` INT NULL DEFAULT '0',
  `goles_visitante` INT NULL DEFAULT '0',
  `id_equipo_local` INT NOT NULL,
  `id_equipo_visitante` INT NOT NULL,
  PRIMARY KEY (`id_partido`),
  INDEX `fk_partido_local` (`id_equipo_local` ASC) VISIBLE,
  INDEX `fk_partido_visitante` (`id_equipo_visitante` ASC) VISIBLE,
  CONSTRAINT `fk_partido_local`
    FOREIGN KEY (`id_equipo_local`)
    REFERENCES `club_futbol_db`.`equipo` (`id_equipo`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_partido_visitante`
    FOREIGN KEY (`id_equipo_visitante`)
    REFERENCES `club_futbol_db`.`equipo` (`id_equipo`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`acta`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`acta` (
  `id_jugador` INT NOT NULL,
  `id_partido` INT NOT NULL,
  `gol` INT NULL DEFAULT '0',
  `tarjeta` VARCHAR(50) NULL DEFAULT NULL,
  `sustitucion` VARCHAR(100) NULL DEFAULT NULL,
  `incidencias` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_jugador`, `id_partido`),
  INDEX `fk_acta_partido` (`id_partido` ASC) VISIBLE,
  CONSTRAINT `fk_acta_jugador`
    FOREIGN KEY (`id_jugador`)
    REFERENCES `club_futbol_db`.`jugador` (`id_jugador`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_acta_partido`
    FOREIGN KEY (`id_partido`)
    REFERENCES `club_futbol_db`.`partido` (`id_partido`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`alineacion`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`alineacion` (
  `id_equipo` INT NOT NULL,
  `id_jugador` INT NOT NULL,
  `id_partido` INT NOT NULL,
  PRIMARY KEY (`id_equipo`, `id_jugador`, `id_partido`),
  INDEX `fk_ali_jugador` (`id_jugador` ASC) VISIBLE,
  INDEX `fk_ali_partido` (`id_partido` ASC) VISIBLE,
  CONSTRAINT `fk_ali_equipo`
    FOREIGN KEY (`id_equipo`)
    REFERENCES `club_futbol_db`.`equipo` (`id_equipo`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_ali_jugador`
    FOREIGN KEY (`id_jugador`)
    REFERENCES `club_futbol_db`.`jugador` (`id_jugador`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_ali_partido`
    FOREIGN KEY (`id_partido`)
    REFERENCES `club_futbol_db`.`partido` (`id_partido`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`directivo`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`directivo` (
  `id_directivo` INT NOT NULL,
  `nombre` VARCHAR(50) NULL DEFAULT NULL,
  `apellidos` VARCHAR(100) NULL DEFAULT NULL,
  `telefono` VARCHAR(20) NULL DEFAULT NULL,
  `cargo` VARCHAR(50) NULL DEFAULT NULL,
  `id_club` INT NOT NULL,
  PRIMARY KEY (`id_directivo`),
  INDEX `fk_directivo_club` (`id_club` ASC) VISIBLE,
  CONSTRAINT `fk_directivo_club`
    FOREIGN KEY (`id_club`)
    REFERENCES `club_futbol_db`.`club` (`id_club`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`entrenador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`entrenador` (
  `id_entrenador` INT NOT NULL,
  `nombre` VARCHAR(50) NULL DEFAULT NULL,
  `apellidos` VARCHAR(100) NULL DEFAULT NULL,
  `telefono` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`id_entrenador`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`entrenador_equipo`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`entrenador_equipo` (
  `id_entrenador` INT NOT NULL,
  `id_equipo` INT NOT NULL,
  PRIMARY KEY (`id_entrenador`, `id_equipo`),
  INDEX `fk_enteqi_equipo` (`id_equipo` ASC) VISIBLE,
  CONSTRAINT `fk_enteqi_entrenador`
    FOREIGN KEY (`id_entrenador`)
    REFERENCES `club_futbol_db`.`entrenador` (`id_entrenador`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_enteqi_equipo`
    FOREIGN KEY (`id_equipo`)
    REFERENCES `club_futbol_db`.`equipo` (`id_equipo`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`familiar`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`familiar` (
  `id_familiar` INT NOT NULL,
  `dni` VARCHAR(20) NULL DEFAULT NULL,
  `nombre` VARCHAR(50) NULL DEFAULT NULL,
  `apellido1` VARCHAR(50) NULL DEFAULT NULL,
  `apellido2` VARCHAR(50) NULL DEFAULT NULL,
  `parentesco` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`id_familiar`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `club_futbol_db`.`familiar_jugador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `club_futbol_db`.`familiar_jugador` (
  `id_familiar` INT NOT NULL,
  `id_jugador` INT NOT NULL,
  PRIMARY KEY (`id_familiar`, `id_jugador`),
  INDEX `fk_famjug_jugador` (`id_jugador` ASC) VISIBLE,
  CONSTRAINT `fk_famjug_familiar`
    FOREIGN KEY (`id_familiar`)
    REFERENCES `club_futbol_db`.`familiar` (`id_familiar`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_famjug_jugador`
    FOREIGN KEY (`id_jugador`)
    REFERENCES `club_futbol_db`.`jugador` (`id_jugador`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
