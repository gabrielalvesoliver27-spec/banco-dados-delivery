USE db_delivery_rapido_saboroso;

-- 1. Inserindo Clientes
INSERT INTO Cliente (nome_completo, cpf, telefone, endereco_padrao, email) VALUES
('João Silva', '123.456.789-00', '(11) 99999-1111', 'Rua das Flores, 123, São Paulo', 'joao@email.com'),
('Maria Oliveira', '987.654.321-11', '(11) 98888-2222', 'Av. Paulista, 500, São Paulo', 'maria@email.com'),
('Carlos Souza', '456.789.123-22', '(21) 97777-3333', 'Rua Copacabana, 50, Rio de Janeiro', 'carlos@email.com');

-- 2. Inserindo Restaurantes
INSERT INTO Restaurante (nome_fantasia, cnpj, endereco_completo, categoria, taxa_entrega) VALUES
('Burger Queen', '11.222.333/0001-01', 'Rua Augusta, 1000', 'Lanches', 5.90),
('Pizza Hot', '44.555.666/0001-02', 'Rua da Mooca, 200', 'Pizzaria', 7.50),
('Sushi Express', '77.888.999/0001-03', 'Av. Liberdade, 300', 'Japonês', 9.00);

-- 3. Inserindo Entregadores
INSERT INTO Entregador (nome, cnh, placa_veiculo, status_disponibilidade) VALUES
('Roberto Motoboy', '12345678900', 'ABC-1234', 'Disponível'),
('Ana Paula', '09876543211', 'XYZ-9876', 'Ocupado');

-- 4. Inserindo Produtos
INSERT INTO Produto (nome, descricao, preco, fk_id_restaurante) VALUES
('X-Bacon', 'Hambúrguer com bacon e queijo', 25.00, 1), -- Burger Queen
('Batata Frita', 'Porção média', 12.00, 1),          -- Burger Queen
('Pizza Calabresa', 'Pizza grande de calabresa', 45.00, 2), -- Pizza Hot
('Coca-Cola 2L', 'Refrigerante garrafa', 10.00, 2), -- Pizza Hot
('Combo Sushi', '20 peças variadas', 60.00, 3);     -- Sushi Express

-- 5. Inserindo Pedidos
INSERT INTO Pedido (valor_total, status_pedido, fk_id_cliente, fk_id_restaurante, fk_id_entregador) VALUES
(37.00, 'Entregue', 1, 1, 1),       -- Pedido do João no Burger Queen
(55.00, 'Saiu para Entrega', 2, 2, 2), -- Pedido da Maria no Pizza Hot
(60.00, 'Preparando', 3, 3, NULL);  -- Pedido do Carlos no Sushi Express (sem entregador ainda)

-- 6. Inserindo Itens dos Pedidos
INSERT INTO Item_Pedido (quantidade, valor_unitario, fk_id_pedido, fk_id_produto) VALUES
(1, 25.00, 1, 1), -- 1 X-Bacon no Pedido 1
(1, 12.00, 1, 2), -- 1 Batata Frita no Pedido 1
(1, 45.00, 2, 3), -- 1 Pizza Calabresa no Pedido 2
(1, 10.00, 2, 4), -- 1 Coca-Cola no Pedido 2
(1, 60.00, 3, 5); -- 1 Combo Sushi no Pedido 3