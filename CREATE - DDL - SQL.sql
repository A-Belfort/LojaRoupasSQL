-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`Clientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Clientes` (
  `CPF` VARCHAR(14) NOT NULL,
  `nome` VARCHAR(60) NOT NULL,
  `email` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`CPF`),
  UNIQUE INDEX `CPF_UNIQUE` (`CPF` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`EnderecoClientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`EnderecoClientes` (
  `logradouro` VARCHAR(45) NOT NULL,
  `numero` INT NOT NULL,
  `bairro` VARCHAR(45) NOT NULL,
  `cidade` VARCHAR(45) NOT NULL,
  `CEP` VARCHAR(9) NOT NULL,
  `UF` CHAR(2) NOT NULL,
  `Clientes_CPF` VARCHAR(14) NOT NULL,
  PRIMARY KEY (`Clientes_CPF`),
  CONSTRAINT `fk_Endereco_Clientes`
    FOREIGN KEY (`Clientes_CPF`)
    REFERENCES `mydb`.`Clientes` (`CPF`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`TelefoneClientes`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`TelefoneClientes` (
  `idTelefone` INT NOT NULL AUTO_INCREMENT,
  `numero` VARCHAR(15) NOT NULL,
  `Clientes_CPF` VARCHAR(14) NOT NULL,
  PRIMARY KEY (`idTelefone`),
  UNIQUE INDEX `idTelefone_UNIQUE` (`idTelefone` ASC) VISIBLE,
  INDEX `fk_Telefone_Clientes1_idx` (`Clientes_CPF` ASC) VISIBLE,
  CONSTRAINT `fk_Telefone_Clientes1`
    FOREIGN KEY (`Clientes_CPF`)
    REFERENCES `mydb`.`Clientes` (`CPF`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Funcionarios`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Funcionarios` (
  `CPF` VARCHAR(14) NOT NULL,
  `nome` VARCHAR(60) NOT NULL,
  `salario` DECIMAL(7,2) ZEROFILL NOT NULL,
  `email` VARCHAR(25) NOT NULL,
  `cargo` VARCHAR(45) NOT NULL,
  `fg` DECIMAL(6,2) ZEROFILL NOT NULL,
  PRIMARY KEY (`CPF`),
  UNIQUE INDEX `CPF_UNIQUE` (`CPF` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Vendas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Vendas` (
  `idVenda` INT NOT NULL AUTO_INCREMENT,
  `statusEntrega` VARCHAR(25) NOT NULL,
  `produtosComprados` VARCHAR(250) NOT NULL,
  `dataVenda` DATE NOT NULL,
  `Clientes_CPF` VARCHAR(14) NOT NULL,
  `Funcionarios_CPF` VARCHAR(14) NOT NULL,
  PRIMARY KEY (`idVenda`),
  UNIQUE INDEX `idVendas_UNIQUE` (`idVenda` ASC) VISIBLE,
  INDEX `fk_Vendas_Clientes1_idx` (`Clientes_CPF` ASC) VISIBLE,
  INDEX `fk_Vendas_Funcionarios1_idx` (`Funcionarios_CPF` ASC) VISIBLE,
  CONSTRAINT `fk_Vendas_Clientes1`
    FOREIGN KEY (`Clientes_CPF`)
    REFERENCES `mydb`.`Clientes` (`CPF`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_Vendas_Funcionarios1`
    FOREIGN KEY (`Funcionarios_CPF`)
    REFERENCES `mydb`.`Funcionarios` (`CPF`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`EnderecoFuncionario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`EnderecoFuncionario` (
  `logradouro` VARCHAR(45) NOT NULL,
  `numero` INT NOT NULL,
  `bairro` VARCHAR(45) NOT NULL,
  `cidade` VARCHAR(45) NOT NULL,
  `CEP` VARCHAR(9) NOT NULL,
  `UF` CHAR(2) NOT NULL,
  `Funcionarios_CPF` VARCHAR(14) NOT NULL,
  PRIMARY KEY (`Funcionarios_CPF`),
  CONSTRAINT `fk_Endereco_Funcionarios1`
    FOREIGN KEY (`Funcionarios_CPF`)
    REFERENCES `mydb`.`Funcionarios` (`CPF`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`TelefoneFuncionario`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`TelefoneFuncionario` (
  `idTelefone` INT NOT NULL AUTO_INCREMENT,
  `numero` VARCHAR(15) NOT NULL,
  `Funcionarios_CPF` VARCHAR(14) NOT NULL,
  PRIMARY KEY (`idTelefone`),
  UNIQUE INDEX `idTelefone_UNIQUE` (`idTelefone` ASC) VISIBLE,
  INDEX `fk_Telefone_Funcionarios1_idx` (`Funcionarios_CPF` ASC) VISIBLE,
  CONSTRAINT `fk_Telefone_Funcionarios1`
    FOREIGN KEY (`Funcionarios_CPF`)
    REFERENCES `mydb`.`Funcionarios` (`CPF`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Estoque`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Estoque` (
  `idEstoque` INT NOT NULL AUTO_INCREMENT,
  `dataEntrada` DATE NOT NULL,
  `dataSaida` DATE NOT NULL,
  `qtdProdutos` INT NOT NULL,
  `Funcionarios_CPF` VARCHAR(14) NOT NULL,
  PRIMARY KEY (`idEstoque`),
  UNIQUE INDEX `idEstoque_UNIQUE` (`idEstoque` ASC) VISIBLE,
  INDEX `fk_Estoque_Funcionarios1_idx` (`Funcionarios_CPF` ASC) VISIBLE,
  CONSTRAINT `fk_Estoque_Funcionarios1`
    FOREIGN KEY (`Funcionarios_CPF`)
    REFERENCES `mydb`.`Funcionarios` (`CPF`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Produto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Produto` (
  `idProduto` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(60) NOT NULL,
  `preco` DECIMAL(7,2) ZEROFILL NOT NULL,
  `cor` VARCHAR(25) NOT NULL,
  `marca` VARCHAR(25) NOT NULL,
  `descricao` VARCHAR(250) NOT NULL,
  `tamanho` VARCHAR(25) NOT NULL,
  `categoriaProduto_idCategoria` INT NOT NULL,
  PRIMARY KEY (`idProduto`),
  UNIQUE INDEX `idProduto_UNIQUE` (`idProduto` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Descontos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Descontos` (
  `idDescontos` INT NOT NULL AUTO_INCREMENT,
  `Produto_idProduto` INT NOT NULL,
  PRIMARY KEY (`idDescontos`, `Produto_idProduto`),
  UNIQUE INDEX `idDescontos_UNIQUE` (`idDescontos` ASC) VISIBLE,
  INDEX `fk_Descontos_Produto1_idx` (`Produto_idProduto` ASC) VISIBLE,
  CONSTRAINT `fk_Descontos_Produto1`
    FOREIGN KEY (`Produto_idProduto`)
    REFERENCES `mydb`.`Produto` (`idProduto`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Fornecedores`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Fornecedores` (
  `idFornecedor` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(60) NOT NULL,
  `email` VARCHAR(25) NOT NULL,
  PRIMARY KEY (`idFornecedor`),
  UNIQUE INDEX `idFornecedores_UNIQUE` (`idFornecedor` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`EnderecoFornecedor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`EnderecoFornecedor` (
  `logradouro` VARCHAR(45) NOT NULL,
  `numero` INT NOT NULL,
  `bairro` VARCHAR(45) NOT NULL,
  `cidade` VARCHAR(45) NOT NULL,
  `CEP` VARCHAR(9) NOT NULL,
  `UF` CHAR(2) NOT NULL,
  `Fornecedores_idFornecedor` INT NOT NULL,
  PRIMARY KEY (`Fornecedores_idFornecedor`),
  CONSTRAINT `fk_Endereco_Fornecedores1`
    FOREIGN KEY (`Fornecedores_idFornecedor`)
    REFERENCES `mydb`.`Fornecedores` (`idFornecedor`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`TelefoneFornecedor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`TelefoneFornecedor` (
  `idTelefone` INT NOT NULL AUTO_INCREMENT,
  `numero` VARCHAR(15) NOT NULL,
  `Fornecedores_idFornecedor` INT NOT NULL,
  PRIMARY KEY (`idTelefone`),
  UNIQUE INDEX `idTelefone_UNIQUE` (`idTelefone` ASC) VISIBLE,
  INDEX `fk_Telefone_Fornecedores1_idx` (`Fornecedores_idFornecedor` ASC) VISIBLE,
  CONSTRAINT `fk_Telefone_Fornecedores1`
    FOREIGN KEY (`Fornecedores_idFornecedor`)
    REFERENCES `mydb`.`Fornecedores` (`idFornecedor`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Fornecedores_Produto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Fornecedores_Produto` (
  `Fornecedores_idFornecedor` INT NOT NULL,
  `Produto_idProduto` INT NOT NULL,
  PRIMARY KEY (`Fornecedores_idFornecedor`, `Produto_idProduto`),
  INDEX `fk_Fornecedores_has_Produto_Produto1_idx` (`Produto_idProduto` ASC) VISIBLE,
  INDEX `fk_Fornecedores_has_Produto_Fornecedores1_idx` (`Fornecedores_idFornecedor` ASC) VISIBLE,
  CONSTRAINT `fk_Fornecedores_has_Produto_Fornecedores1`
    FOREIGN KEY (`Fornecedores_idFornecedor`)
    REFERENCES `mydb`.`Fornecedores` (`idFornecedor`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_Fornecedores_has_Produto_Produto1`
    FOREIGN KEY (`Produto_idProduto`)
    REFERENCES `mydb`.`Produto` (`idProduto`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`Produto_Vendas`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`Produto_Vendas` (
  `Produto_idProduto` INT NOT NULL,
  `Vendas_idVenda` INT NOT NULL,
  `qtdProdutos` INT NOT NULL,
  `preco` DECIMAL(7,2) ZEROFILL NOT NULL,
  PRIMARY KEY (`Produto_idProduto`, `Vendas_idVenda`),
  INDEX `fk_Produto_has_Vendas_Vendas1_idx` (`Vendas_idVenda` ASC) VISIBLE,
  INDEX `fk_Produto_has_Vendas_Produto1_idx` (`Produto_idProduto` ASC) VISIBLE,
  CONSTRAINT `fk_Produto_has_Vendas_Produto1`
    FOREIGN KEY (`Produto_idProduto`)
    REFERENCES `mydb`.`Produto` (`idProduto`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_Produto_has_Vendas_Vendas1`
    FOREIGN KEY (`Vendas_idVenda`)
    REFERENCES `mydb`.`Vendas` (`idVenda`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`categoriaProduto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `mydb`.`categoriaProduto` (
  `Produto_idProduto` INT NOT NULL,
  `Estoque_idEstoque` INT NOT NULL,
  `idCategoriaProduto` INT NOT NULL,
  `acessorios` VARCHAR(45) NOT NULL,
  `infantil` VARCHAR(45) NOT NULL,
  `genero` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Produto_idProduto`, `Estoque_idEstoque`, `idCategoriaProduto`),
  INDEX `fk_Produto_has_Estoque_Estoque1_idx` (`Estoque_idEstoque` ASC) VISIBLE,
  INDEX `fk_Produto_has_Estoque_Produto1_idx` (`Produto_idProduto` ASC) VISIBLE,
  CONSTRAINT `fk_Produto_has_Estoque_Produto1`
    FOREIGN KEY (`Produto_idProduto`)
    REFERENCES `mydb`.`Produto` (`idProduto`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_Produto_has_Estoque_Estoque1`
    FOREIGN KEY (`Estoque_idEstoque`)
    REFERENCES `mydb`.`Estoque` (`idEstoque`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;