-- Clientes
INSERT INTO clientes (nome, telefone, email) VALUES
('Carlos Silva', '1111-1111', 'carlos@email.com'),
('Oficina ABC', '2222-2222', 'contato@abc.com');

-- Veículos
INSERT INTO veiculos (id_cliente, modelo, placa, ano) VALUES
(1, 'Gol', 'AAA1234', 2015),
(1, 'Civic', 'BBB5678', 2018);

-- Funcionários
INSERT INTO funcionarios (nome, cargo) VALUES
('João', 'Mecânico'),
('Maria', 'Recepcionista');

-- Serviços
INSERT INTO servicos (descricao, preco) VALUES
('Troca de óleo', 100.00),
('Alinhamento', 80.00);

-- Ordens de serviço
INSERT INTO ordens_servico (id_veiculo, id_funcionario, data_servico, status) VALUES
(1, 1, '2025-09-01', 'Concluído'),
(2, 1, '2025-09-02', 'Em andamento');

-- Itens da ordem
INSERT INTO itens_ordem (id_ordem, id_servico, quantidade, preco_unit) VALUES
(1, 1, 1, 100.00),
(1, 2, 1, 80.00),
(2, 2, 1, 80.00);

-- Estoque
INSERT INTO estoque (nome_peca, quantidade, preco) VALUES
('Óleo 5W30', 50, 25.00),
('Filtro de óleo', 30, 15.00);

-- Pagamentos
INSERT INTO pagamentos (id_ordem, forma_pagamento, valor) VALUES
(1, 'Cartão', 180.00),
(2, 'Dinheiro', 80.00);
