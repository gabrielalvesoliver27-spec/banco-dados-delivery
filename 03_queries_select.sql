USE db_delivery_rapido_saboroso;

-- Consulta 1: Listar todos os clientes ordenados pelo nome (ORDER BY)
SELECT * FROM Cliente ORDER BY nome_completo ASC;

-- Consulta 2: Listar apenas produtos que custam mais de R$ 20,00 (WHERE)
SELECT nome, preco FROM Produto WHERE preco > 20.00;

-- Consulta 3: Relatório de Pedidos com nomes dos Clientes e Restaurantes (JOIN)
SELECT 
    p.id_pedido,
    p.data_hora,
    c.nome_completo AS Cliente,
    r.nome_fantasia AS Restaurante,
    p.status_pedido,
    p.valor_total
FROM Pedido p
JOIN Cliente c ON p.fk_id_cliente = c.id_cliente
JOIN Restaurante r ON p.fk_id_restaurante = r.id_restaurante;

-- Consulta 4: Top 3 produtos mais caros do sistema (LIMIT e ORDER BY)
SELECT nome, preco 
FROM Produto 
ORDER BY preco DESC 
LIMIT 3;