-- Criação do esquema
DROP SCHEMA IF EXISTS oficina CASCADE;
CREATE SCHEMA oficina;
SET search_path TO oficina;

-- Clientes
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100)
);

-- Veículos
CREATE TABLE veiculos (
    id_veiculo SERIAL PRIMARY KEY,
    id_cliente INT REFERENCES clientes(id_cliente),
    modelo VARCHAR(50) NOT NULL,
    placa VARCHAR(10) UNIQUE NOT NULL,
    ano INT
);

-- Funcionários
CREATE TABLE funcionarios (
    id_funcionario SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50)
);

-- Serviços
CREATE TABLE servicos (
    id_servico SERIAL PRIMARY KEY,
    descricao VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

-- Ordens de serviço
CREATE TABLE ordens_servico (
    id_ordem SERIAL PRIMARY KEY,
    id_veiculo INT REFERENCES veiculos(id_veiculo),
    id_funcionario INT REFERENCES funcionarios(id_funcionario),
    data_servico DATE NOT NULL,
    status VARCHAR(20)
);

-- Itens da ordem (peças usadas)
CREATE TABLE itens_ordem (
    id_item SERIAL PRIMARY KEY,
    id_ordem INT REFERENCES ordens_servico(id_ordem),
    id_servico INT REFERENCES servicos(id_servico),
    quantidade INT NOT NULL,
    preco_unit DECIMAL(10,2) NOT NULL
);

-- Estoque de peças
CREATE TABLE estoque (
    id_estoque SERIAL PRIMARY KEY,
    nome_peca VARCHAR(100) NOT NULL,
    quantidade INT NOT NULL,
    preco DECIMAL(10,2)
);

-- Pagamentos
CREATE TABLE pagamentos (
    id_pagamento SERIAL PRIMARY KEY,
    id_ordem INT REFERENCES ordens_servico(id_ordem),
    forma_pagamento VARCHAR(50),
    valor DECIMAL(10,2) NOT NULL
);

-- View de faturamento total por ordem
CREATE OR REPLACE VIEW vw_ordem_totais AS
SELECT o.id_ordem, c.nome AS cliente, SUM(i.quantidade * i.preco_unit) AS valor_total
FROM ordens_servico o
JOIN veiculos v ON o.id_veiculo = v.id_veiculo
JOIN clientes c ON v.id_cliente = c.id_cliente
JOIN itens_ordem i ON o.id_ordem = i.id_ordem
GROUP BY o.id_ordem, c.nome;
