# Projeto de Banco de Dados – Oficina

## Descrição do Projeto
Este projeto implementa a modelagem lógica de um banco de dados para uma oficina.  
Foram criadas tabelas, relacionamentos, chaves primárias e estrangeiras, constraints e views para facilitar consultas complexas.

O banco contempla os principais elementos de uma oficina:
- Clientes e seus veículos
- Funcionários e mecânicos
- Serviços realizados
- Ordens de serviço e pagamentos
- Estoque de peças

O repositório contém:
- `ddl.sql` → criação do esquema do banco de dados
- `dml.sql` → inserção de dados de teste
- `queries.sql` → consultas SQL para validação e análise

As queries permitem responder perguntas como:
- Quantos serviços cada cliente realizou?
- Quais mecânicos realizaram mais serviços?
- Quais peças estão com estoque baixo?
- Faturamento por período e tipo de serviço
