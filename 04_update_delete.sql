USE db_delivery_rapido_saboroso;

-- === COMANDOS DE UPDATE ===

-- 1. Atualizar a taxa de entrega da 'Pizza Hot' para R$ 8.00
UPDATE Restaurante 
SET taxa_entrega = 8.00 
WHERE nome_fantasia = 'Pizza Hot';

-- 2. Atualizar o status do pedido #3 para 'Saiu para Entrega' e atribuir o entregador #1
UPDATE Pedido 
SET status_pedido = 'Saiu para Entrega', fk_id_entregador = 1 
WHERE id_pedido = 3;

-- 3. Corrigir o endereço do cliente João Silva
UPDATE Cliente 
SET endereco_padrao = 'Rua Nova, 999, São Paulo' 
WHERE id_cliente = 1;


-- === COMANDOS DE DELETE ===

-- 1. Excluir um item de pedido específico (Ex: Removeu a Coca-Cola do pedido #2)
DELETE FROM Item_Pedido 
WHERE id_pedido = 2 AND fk_id_produto = 4;

-- 2. Excluir entregadores que estão com status 'Offline' (Limpeza de cadastro)
DELETE FROM Entregador 
WHERE status_disponibilidade = 'Offline';

-- 3. Excluir um produto que não está mais no cardápio (Ex: Batata Frita)
-- Nota: Só funciona se não houver pedidos vinculados a ele, ou precisa deletar o item_pedido antes
DELETE FROM Produto 
WHERE nome = 'Batata Frita' AND id_produto NOT IN (SELECT fk_id_produto FROM Item_Pedido);