ALTER TABLE `Funcionarios`
MODIFY COLUMN `email` VARCHAR(60);

ALTER TABLE `Funcionarios`
ADD COLUMN `RG` VARCHAR(14);

ALTER TABLE `Clientes`
MODIFY COLUMN `email` VARCHAR(60);

ALTER TABLE `categoriaProduto`
ADD COLUMN `nome` VARCHAR(60) NOT NULL;

ALTER TABLE `Fornecedores`
MODIFY COLUMN `email` VARCHAR(60);

ALTER TABLE `Descontos`
ADD COLUMN `porcentagemDesconto` INT;

ALTER TABLE `Clientes`
ADD COLUMN `genero` VARCHAR(45);

ALTER TABLE `Clientes`
ADD COLUMN `fidelidadePontos` INT;

ALTER TABLE `Descontos`
ADD COLUMN `clienteParaCPF` VARCHAR(14);

ALTER TABLE `Fornecedores_Produto`
ADD COLUMN `qtdFornecida` INT; 

ALTER TABLE `Produto`
DROP COLUMN `categoriaProduto_idCategoria`;