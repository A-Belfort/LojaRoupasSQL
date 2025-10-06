-- 1 - Produtos com desconto, e o valor com o desconto
CREATE VIEW RelatorioPromocoes AS
  SELECT prod.idProduto "id do Produto",
    prod.nome "Produto",
    concat("R$ ", format(prod.preco, 2, 'de_DE')) "Preço original",
    concat(format(des.porcentagemDesconto,2,'de_'), "%") "% desconto",
    concat("R$ ", format(prod.preco * (1.0 - (des.porcentagemDesconto/ 100)), 2, 'de_DE')) "Preço com desconto",
    prod.tamanho "Tamanho",
    prod.cor "Cor",
    cat.nome "Categoria",
    CASE 
      WHEN des.clienteParaCPF IS NULL THEN "Não exclusivo"
      ELSE cli.nome
      END AS "Exclusivo p/ Cliente"
    FROM Produto prod
      inner join categoriaProduto cat on cat.idCategoriaProduto = prod.idProduto
      inner join Descontos des on des.Produto_idProduto = prod.idProduto
      left join Clientes cli on cli.CPF = des.clienteParaCPF
        order by prod.idProduto;

-- 2 - CLientes com 40 pontos de fidelidade ou mais
CREATE VIEW RelatorioClientesComFidelidade AS
  SELECT cli.nome "Nome do Cliente",
    cli.CPF "CPF",
    cli.email "e-mail",
    CASE
      WHEN cli.genero IS NULL THEN "Não especificado"
      ELSE cli.genero
      END AS "Gênero",
    cli.fidelidadePontos "Pontos de Fidelidade",
    count(des.idDescontos) "Descontos elegíveis"
    FROM Clientes cli
      left join Descontos des on des.clienteParaCPF = cli.CPF
        WHERE cli.fidelidadePontos >= 40
        GROUP BY cli.CPF;

-- 3 - Lista geral de vendas
CREATE VIEW RelatorioVendas AS
  SELECT 
    venda.idVenda "ID da venda",
    prod.nome "Produto",
    vn.qtdProdutos "Quantidade",
    concat("R$ ", format(prod.preco * vn.qtdProdutos, 2, 'de_DE')) "Preço da compra",
    (SELECT cli.nome 
      FROM Clientes cli WHERE cli.CPF = venda.Clientes_CPF) AS "Cliente",
    venda.statusEntrega "Status",
    (SELECT func.nome
      FROM Funcionarios func WHERE func.CPF = venda.Funcionarios_CPF) AS "Funcionário responsável"
    FROM Vendas venda
      inner join Produto_Vendas vn on vn.Vendas_idVenda = venda.idVenda
      inner join Produto prod on prod.idProduto = vn.Produto_idProduto;

-- 4 - Lista de vendas ENTREGUES
CREATE VIEW RelatorioVendasEntregues AS
  SELECT
    venda.idVenda "ID da venda",
    prod.nome "Produto",
    vn.qtdProdutos "Quantidade",
    concat("R$ ", format(prod.preco * vn.qtdProdutos, 2, 'de_DE')) "Preço da compra",
    (SELECT cli.nome 
      FROM Clientes cli WHERE cli.CPF = venda.Clientes_CPF) AS "Cliente",
    venda.statusEntrega "Status",
    (SELECT func.nome
      FROM Funcionarios func WHERE func.CPF = venda.Funcionarios_CPF) AS "Funcionário responsável"
    FROM Vendas venda
      inner join Produto_Vendas vn on vn.Vendas_idVenda = venda.idVenda
      inner join Produto prod on prod.idProduto = vn.Produto_idProduto
      WHERE venda.statusEntrega = "Entregue";

-- 5 - Lista de vendas PENDENTES
CREATE VIEW RelatorioVendasPendentes AS
  SELECT
    venda.idVenda "ID da venda",
    prod.nome "Produto",
    vn.qtdProdutos "Quantidade",
    concat("R$ ", format(prod.preco * vn.qtdProdutos, 2, 'de_DE')) "Preço da compra",
    (SELECT cli.nome 
      FROM Clientes cli WHERE cli.CPF = venda.Clientes_CPF) AS "Cliente",
    venda.statusEntrega "Status",
    (SELECT func.nome
      FROM Funcionarios func WHERE func.CPF = venda.Funcionarios_CPF) AS "Funcionário responsável"
    FROM Vendas venda
      inner join Produto_Vendas vn on vn.Vendas_idVenda = venda.idVenda
      inner join Produto prod on prod.idProduto = vn.Produto_idProduto
      WHERE venda.statusEntrega <> "Entregue"
      ORDER BY venda.statusEntrega;

-- 6 - Lista de produtos, com a quantidade enviada e quem foi o fornecedor
CREATE VIEW RelatorioFornecimento AS 
  SELECT prod.nome "Nome do produto",
    log.qtdFornecida "Quantidade Enviada",
    forn.nome "Nome do fornecedor",
    est.dataEntrada "Data de Entrada"
    FROM Fornecedores_Produto log
      inner join Fornecedores forn on forn.idFornecedor = log.Fornecedores_idFornecedor
      inner join Produto prod on prod.idProduto = log.Produto_idProduto
      inner join Estoque est on est.idEstoque = prod.idProduto
      order by prod.idProduto;

-- 7 - Lista geral do estoque
CREATE VIEW RelatorioEstoque AS
  SELECT 
    cat.nome "Categoria",
    prod.nome "Nome do produto",
    est.qtdProdutos "Quantidade em estoque",
    est.dataEntrada "Data de entrada no estoque",
    est.dataSaida "Data de saída no estoque",
    prod.idProduto "ID do Produto"
    FROM categoriaProduto cat
      inner join Estoque est on est.idEstoque = cat.idCategoriaProduto
      inner join Produto prod on prod.idProduto = cat.idCategoriaProduto
      ORDER BY cat.nome;

-- 8 - Lista de produtos COM estoque
SELECT
  cat.nome "Categoria",
  prod.nome "Nome do produto",
  est.qtdProdutos "Quantidade em estoque",
  prod.idProduto "ID do Produto"
  FROM categoriaProduto cat
    inner join Estoque est on est.idEstoque = cat.idCategoriaProduto
    inner join Produto prod on prod.idProduto = cat.idCategoriaProduto
    WHERE est.qtdProdutos > 0
    ORDER BY cat.nome;

-- 9 - Lista de produtos FORA de estoque
SELECT
  cat.nome "Categoria",
  prod.nome "Nome do produto",
  est.qtdProdutos "Quantidade em estoque",
  prod.idProduto "ID do Produto"
  FROM categoriaProduto cat
    inner join Estoque est on est.idEstoque = cat.idCategoriaProduto
    inner join Produto prod on prod.idProduto = cat.idCategoriaProduto
    WHERE est.qtdProdutos <= 0
    ORDER BY cat.nome;

-- 10 - Relatório de funcionários com vendas de maior valor
CREATE VIEW RelatorioFuncionariosMaisValiosos AS
SELECT
  f.nome AS "Nome do Funcionário",
  f.cargo AS "Cargo",
  COUNT(DISTINCT v.idVenda) AS "Total de Vendas",
  CONCAT('R$ ', FORMAT(SUM(pv.qtdProdutos * pv.preco), 2, 'de_DE')) AS "Valor Total Gerado"
FROM Funcionarios f
INNER JOIN Vendas v ON f.CPF = v.Funcionarios_CPF
INNER JOIN Produto_Vendas pv ON v.idVenda = pv.Vendas_idVenda
GROUP BY f.CPF, f.nome, f.cargo
ORDER BY SUM(pv.qtdProdutos * pv.preco) DESC;

-- 11 - Relatório de funcionários responsáveis pelos produtos de maior valor no estoque
SELECT
    f.nome AS "Nome do Funcionário",
    f.cargo AS "Cargo",
    concat("R$ ",format(SUM(p.preco * e.qtdProdutos),2,'de_DE')) AS "Valor Total de Produtos no Estoque"
FROM Funcionarios f
INNER JOIN Estoque e ON f.CPF = e.Funcionarios_CPF
INNER JOIN Produto p ON e.idEstoque = p.idProduto
GROUP BY f.CPF
ORDER BY SUM(p.preco * e.qtdProdutos) DESC;

-- 12 - Relatório de vendas totais por clientes
SELECT
  c.nome AS "Nome do Cliente",
  c.CPF AS "CPF",
  concat("R$ ",format(SUM(pv.qtdProdutos * pv.preco),2,'de_DE')) AS "Total Gasto"
FROM Clientes c
INNER JOIN Vendas v ON c.CPF = v.Clientes_CPF
INNER JOIN Produto_Vendas pv ON v.idVenda = pv.Vendas_idVenda
GROUP BY c.CPF
ORDER BY SUM(pv.qtdProdutos * pv.preco) DESC;


-- 13 - Relatório de vendas por funcionários no último mês
SELECT
  f.nome AS "Nome do Funcionário",
  COUNT(v.idVenda) AS "Total de Vendas",
  concat('R$ ',format(SUM(pv.qtdProdutos * pv.preco),2,'de_DE')) AS "Valor Total Vendido"
FROM Funcionarios f
INNER JOIN Vendas v ON f.CPF = v.Funcionarios_CPF
INNER JOIN Produto_Vendas pv ON v.idVenda = pv.Vendas_idVenda
WHERE v.dataVenda >= DATE_SUB(CURDATE(), INTERVAL '1:7' YEAR_MONTH) -- insert de vendas botou as vendas pro ano de 2024
GROUP BY f.CPF
ORDER BY SUM(pv.qtdProdutos * pv.preco) DESC;


-- 14 - Relatório de produtos mais vendidos
SELECT
  p.nome AS "Produto",
  p.marca AS "Marca",
  SUM(pv.qtdProdutos) AS "Total de Unidades Vendidas"
FROM Produto p
INNER JOIN Produto_Vendas pv ON p.idProduto = pv.Produto_idProduto
GROUP BY p.idProduto
ORDER BY SUM(pv.qtdProdutos) DESC
LIMIT 10;

-- 15 - Relatório de clientes que compraram um produto específico
SELECT DISTINCT
  c.nome AS "Nome do Cliente",
  c.email AS "Email"
FROM Clientes c
INNER JOIN Vendas v ON c.CPF = v.Clientes_CPF
INNER JOIN Produto_Vendas pv ON v.idVenda = pv.Vendas_idVenda
WHERE pv.Produto_idProduto = 2;

-- 18 - Relatório de vendas agrupadas por categoria
CREATE VIEW RelatorioVendasPorCategoria AS
SELECT
  cat.nome AS "Categoria",
  concat('R$ ',format(SUM(pv.qtdProdutos * pv.preco),2, 'de_DE')) AS "Total de Vendas da Categoria"
FROM categoriaProduto cat
INNER JOIN Produto p ON cat.Produto_idProduto = p.idProduto
INNER JOIN Produto_Vendas pv ON p.idProduto = pv.Produto_idProduto
GROUP BY cat.nome
ORDER BY SUM(pv.qtdProdutos * pv.preco) DESC;

-- 19 - Relatório de produtos com maior valor em estoque
CREATE VIEW RelatorioProdutosMaiorValorEstoque AS
SELECT
  p.nome AS "Nome do Produto",
  p.marca AS "Marca",
  concat('R$ ',format(p.preco, 2, 'de_DE')) AS "Preço Unitário",
  est.qtdProdutos AS "Quantidade em Estoque",
  CONCAT('R$ ', FORMAT(p.preco * est.qtdProdutos, 2, 'de_DE')) AS "Valor Total em Estoque"
FROM Produto p
INNER JOIN Estoque est ON p.idProduto = est.idEstoque
ORDER BY (p.preco * est.qtdProdutos) DESC
LIMIT 10;

-- 20 - Relatório de fornecedores que não forneceram produtos nos último dois anos
SELECT
  f.nome AS "Nome do Fornecedor"
FROM Fornecedores f
LEFT JOIN Fornecedores_Produto fp ON f.idFornecedor = fp.Fornecedores_idFornecedor
LEFT JOIN Produto p ON fp.Produto_idProduto = p.idProduto
LEFT JOIN Estoque e ON p.idProduto = e.idEstoque
WHERE e.dataEntrada IS NULL OR e.dataEntrada < DATE_SUB(CURDATE(), INTERVAL 2 YEAR)
GROUP BY f.idFornecedor;
