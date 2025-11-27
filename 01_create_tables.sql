-- Criação do Banco de Dados
CREATE DATABASE IF NOT EXISTS db_delivery_rapido_saboroso;
USE db_delivery_rapido_saboroso;

-- Tabela Cliente
CREATE TABLE Cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    endereco_padrao VARCHAR(255),
    email VARCHAR(100)
);

-- Tabela Restaurante
CREATE TABLE Restaurante (
    id_restaurante INT AUTO_INCREMENT PRIMARY KEY,
    nome_fantasia VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) UNIQUE NOT NULL,
    endereco_completo VARCHAR(255),
    categoria VARCHAR(50),
    taxa_entrega DECIMAL(5,2)
);

-- Tabela Entregador
CREATE TABLE Entregador (
    id_entregador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnh VARCHAR(20) UNIQUE NOT NULL,
    placa_veiculo VARCHAR(10),
    status_disponibilidade ENUM('Disponível', 'Ocupado', 'Offline') DEFAULT 'Offline'
);

-- Tabela Produto
CREATE TABLE Produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    fk_id_restaurante INT,
    FOREIGN KEY (fk_id_restaurante) REFERENCES Restaurante(id_restaurante)
);

-- Tabela Pedido
CREATE TABLE Pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10,2),
    status_pedido ENUM('Pendente', 'Preparando', 'Saiu para Entrega', 'Entregue', 'Cancelado'),
    fk_id_cliente INT,
    fk_id_restaurante INT,
    fk_id_entregador INT,
    FOREIGN KEY (fk_id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (fk_id_restaurante) REFERENCES Restaurante(id_restaurante),
    FOREIGN KEY (fk_id_entregador) REFERENCES Entregador(id_entregador)
);

-- Tabela Item_Pedido (Associativa)
CREATE TABLE Item_Pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    quantidade INT NOT NULL,
    valor_unitario DECIMAL(10,2) NOT NULL,
    fk_id_pedido INT,
    fk_id_produto INT,
    FOREIGN KEY (fk_id_pedido) REFERENCES Pedido(id_pedido),
    FOREIGN KEY (fk_id_produto) REFERENCES Produto(id_produto)
);