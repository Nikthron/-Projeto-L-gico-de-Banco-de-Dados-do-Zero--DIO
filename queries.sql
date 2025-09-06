-- Recuperação simples
SELECT * FROM clientes;

-- Filtro com WHERE
SELECT * FROM veiculos WHERE ano > 2016;

-- Atributos derivados (view)
SELECT * FROM vw_ordem_totais;

-- Ordenação
SELECT * FROM servicos ORDER BY preco DESC;

-- HAVING (funcionários com mais de 1 serviço)
SELECT f.nome, COUNT(o.id_ordem) AS total_servicos
FROM funcionarios f
JOIN ordens_servico o ON f.id_funcionario = o.id_funcionario
GROUP BY f.nome
HAVING COUNT(o.id_ordem) > 1;

-- JOIN estoque e itens da ordem
SELECT e.nome_peca, SUM(i.quantidade) AS total_usado
FROM estoque e
JOIN itens_ordem i ON e.id_estoque = i.id_ordem -- apenas exemplo de relacionamento
GROUP BY e.nome_peca;

-- Faturamento por cliente
SELECT c.nome AS cliente, SUM(i.quantidade * i.preco_unit) AS faturamento
FROM ordens_servico o
JOIN veiculos v ON o.id_veiculo = v.id_veiculo
JOIN clientes c ON v.id_cliente = c.id_cliente
JOIN itens_ordem i ON o.id_ordem = i.id_ordem
GROUP BY c.nome
ORDER BY faturamento DESC;
