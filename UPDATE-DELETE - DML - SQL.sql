-- Trava de segurança        
SET SQL_SAFE_UPDATES = 0;

UPDATE Estoque
SET qtdProdutos = 25
WHERE idEstoque = 1;

UPDATE Estoque
SET qtdProdutos = 10
WHERE idEstoque = 2;

UPDATE Estoque 
SET qtdProdutos = 0
WHERE idEstoque = 6 OR 
  idEstoque = 14 OR 
  idEstoque = 27 OR 
  idEstoque = 28;

UPDATE Clientes
SET fidelidadePontos = 120
WHERE nome LIKE "Carlos%" OR 
  nome LIKE "Ricardo%" OR 
  nome LIKE "Sofia%";

UPDATE Clientes
SET fidelidadePontos = 75
WHERE nome LIKE "Ana%" OR
  nome LIKE "Thiago%" OR 
  nome LIKE "Fernanda%" OR 
  nome LIKE "Maria%" OR 
  nome LIKE "Pedro";

UPDATE Clientes
SET genero = "Feminino"
WHERE nome LIKE "Fernanda%" OR 
  nome LIKE "Larissa%" OR 
  nome LIKE "Amanda%" OR 
  nome LIKE "Patrícia%";

UPDATE Clientes
SET genero = "Masculino"
WHERE nome LIKE "Carlos%" OR 
  nome LIKE "Ricardo%" OR
  nome LIKE "Rafael%" OR 
  nome LIKE "Daniel%" OR 
  nome LIKE "Gustavo%";

UPDATE Clientes
SET email = "larissa.nova@email.com"
WHERE nome LIKE "Larissa%";

UPDATE Funcionarios
SET email = "joao.novo@email.com"
WHERE nome LIKE "João%";

UPDATE Funcionarios
SET RG = "12.345.678-9"
WHERE nome LIKE "Fernanda%";

UPDATE Vendas
SET statusEntrega = "Entregue"
WHERE idVenda = 1;

UPDATE Vendas
SET statusEntrega = "A caminho"
WHERE idVenda = 2;

UPDATE Descontos
SET porcentagemDesconto = 15
WHERE idDescontos = 2;

UPDATE Descontos
SET porcentagemDesconto = 20
WHERE idDescontos = 3;

UPDATE Descontos
SET clienteParaCPF = "334.455.667-78"
WHERE idDescontos = 5 OR idDescontos = 6;

UPDATE Descontos
SET clienteParaCPF = "012.345.678-90"
WHERE idDescontos = 1;

UPDATE Fornecedores_Produto
SET qtdFornecida = 100
WHERE Fornecedores_idFornecedor = 1 AND Produto_idProduto = 1;

UPDATE Fornecedores_Produto
SET qtdFornecida = 50
WHERE Fornecedores_idFornecedor = 2 AND Produto_idProduto = 2;


START TRANSACTION;

DELETE FROM Estoque
  WHERE idEstoque = 40;

DELETE FROM Produto 
  WHERE idProduto = 40;

ROLLBACK;
COMMIT;
