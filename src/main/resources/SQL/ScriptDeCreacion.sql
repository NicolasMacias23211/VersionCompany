-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema versionsCompany
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema versionsCompany
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `versionsCompany` DEFAULT CHARACTER SET utf8 ;
USE `versionsCompany` ;

-- -----------------------------------------------------
-- Table `versionsCompany`.`company`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `versionsCompany`.`company` (
  `id_company` INT NOT NULL,
  `codigo_company` VARCHAR(45) NOT NULL,
  `name_company` VARCHAR(45) NOT NULL,
  `description_company` VARCHAR(100) NULL,
  PRIMARY KEY (`id_company`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `versionsCompany`.`application`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `versionsCompany`.`application` (
  `app_id` INT NOT NULL,
  `app_code` VARCHAR(45) NOT NULL,
  `app_name` VARCHAR(45) NOT NULL,
  `app_description` VARCHAR(100) NULL,
  PRIMARY KEY (`app_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `versionsCompany`.`version`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `versionsCompany`.`version` (
  `version_id` INT NOT NULL,
  `app_id` INT NOT NULL,
  `version` VARCHAR(45) NOT NULL,
  `version_description` VARCHAR(100) NULL,
  PRIMARY KEY (`version_id`),
  INDEX `fk_version_application1_idx` (`app_id` ASC) VISIBLE,
  CONSTRAINT `fk_version_application1`
    FOREIGN KEY (`app_id`)
    REFERENCES `versionsCompany`.`application` (`app_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `versionsCompany`.`version_company`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `versionsCompany`.`version_company` (
  `version_company_id` INT NOT NULL,
  `company_id` INT NOT NULL,
  `version_id` INT NOT NULL,
  `version_company_description` VARCHAR(100) NULL,
  PRIMARY KEY (`version_company_id`),
  INDEX `fk_version_company_company_idx` (`company_id` ASC) VISIBLE,
  INDEX `fk_version_company_version1_idx` (`version_id` ASC) VISIBLE,
  CONSTRAINT `fk_version_company_company`
    FOREIGN KEY (`company_id`)
    REFERENCES `versionsCompany`.`company` (`id_company`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_version_company_version1`
    FOREIGN KEY (`version_id`)
    REFERENCES `versionsCompany`.`version` (`version_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;


-- procedmineto almacenado para insertar datos --


DELIMITER $$

CREATE PROCEDURE InsertarDatosDesdeTMP()
BEGIN
    -- Variables para el cursor
    DECLARE v_id_company INT;
    DECLARE v_codigo_company VARCHAR(45);
    DECLARE v_name_company VARCHAR(45);
    DECLARE v_description_company VARCHAR(100);
    DECLARE v_version_id INT;
    DECLARE v_app_id INT;
    DECLARE v_version VARCHAR(45);
    DECLARE v_version_description VARCHAR(100);
    DECLARE v_version_company_id INT;
    DECLARE v_company_id INT;
    DECLARE v_version_company_description VARCHAR(100);
    DECLARE v_app_code VARCHAR(45);
    DECLARE v_app_name VARCHAR(45);
    DECLARE v_app_description VARCHAR(100);

    DECLARE done INT DEFAULT 0;

    -- Definir cursor
    DECLARE CTemporal CURSOR FOR
        SELECT id_company, codigo_company, name_company, description_company,
               version_id, app_id, version, version_description, version_company_id,
               company_id, version_company_description, app_code, app_name, app_description
        FROM TMP_LLENAR_CAMPOS;

    -- Handler para final de cursor
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN CTemporal;

    read_loop: LOOP
        FETCH CTemporal INTO v_id_company, v_codigo_company, v_name_company, v_description_company,
                            v_version_id, v_app_id, v_version, v_version_description,
                            v_version_company_id, v_company_id, v_version_company_description,
                            v_app_code, v_app_name, v_app_description;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Insertar en company si no existe
        IF NOT EXISTS (SELECT 1 FROM company WHERE id_company = v_id_company) THEN
            INSERT INTO company (id_company, codigo_company, name_company, description_company)
            VALUES (v_id_company, v_codigo_company, v_name_company, v_description_company);
        END IF;

        -- Insertar en application si no existe
        IF NOT EXISTS (SELECT 1 FROM application WHERE app_id = v_app_id) THEN
            INSERT INTO application (app_id, app_code, app_name, app_description)
            VALUES (v_app_id, v_app_code, v_app_name, v_app_description);
        END IF;

        -- Insertar en version si no existe
        IF NOT EXISTS (SELECT 1 FROM version WHERE version_id = v_version_id) THEN
            INSERT INTO version (version_id, app_id, version, version_description)
            VALUES (v_version_id, v_app_id, v_version, v_version_description);
        END IF;

        -- Insertar en version_company si no existe
        IF NOT EXISTS (SELECT 1 FROM version_company WHERE version_company_id = v_version_company_id) THEN
            INSERT INTO version_company (version_company_id, company_id, version_id, version_company_description)
            VALUES (v_version_company_id, v_company_id, v_version_id, v_version_company_description);
        END IF;

    END LOOP;

    CLOSE CTemporal;
END$$

DELIMITER ;
