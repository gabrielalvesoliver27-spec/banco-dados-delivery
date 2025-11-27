# Projeto de Banco de Dados - Delivery "Rápido & Saboroso"

## 📌 Descrição do Projeto
Este projeto consiste na modelagem e implementação de um banco de dados relacional para um sistema de delivery de comida. O objetivo é gerenciar clientes, restaurantes, produtos, entregadores e o fluxo de pedidos.

O projeto foi desenvolvido como parte da disciplina de Modelagem de Banco de Dados (Experiência Prática).

## 🛠 Tecnologias Utilizadas
* **Linguagem:** SQL (Standard/MySQL)
* **Ferramenta:** MySQL Workbench / Scripts SQL
* **Modelagem:** Diagrama Entidade-Relacionamento (DER)

## 📂 Estrutura do Repositório
* `01_create_tables.sql`: Script DDL para criação do banco e tabelas.
* `02_insert_data.sql`: Script DML para inserção de dados fictícios para testes.
* `03_queries_select.sql`: Consultas diversas utilizando JOIN, WHERE, ORDER BY.
* `04_update_delete.sql`: Scripts de manipulação de dados (atualização e exclusão).

## 🚀 Como Executar
1. Abra sua ferramenta de banco de dados (MySQL Workbench, DBeaver, etc).
2. Execute o script `01_create_tables.sql` para criar a estrutura.
3. Execute o script `02_insert_data.sql` para popular o banco.
4. Utilize os scripts `03` e `04` para testar as consultas e manipulações.

## 📋 Modelo Lógico
O banco segue a normalização até a 3FN, contendo tabelas para Clientes, Restaurantes, Produtos, Entregadores, Pedidos e Itens de Pedido.