USE Pizzaria;


DROP VIEW IF EXISTS vw_pedidos_itens;
CREATE VIEW vw_pedidos_itens AS
SELECT p.*, c.nome AS cliente, i.pizza_id, pz.nome AS pizza, i.quantidade, i.valor AS preco_unitario
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.cliente_id
INNER JOIN Itens_Pedido i ON p.pedido_id = i.pedido_id
INNER JOIN Pizzas pz ON i.pizza_id = pz.pizza_id;


DROP VIEW IF EXISTS vw_pedidos_subtotal;
CREATE VIEW vw_pedidos_subtotal AS
SELECT p.*, c.nome AS cliente, i.pizza_id, pz.nome AS pizza, i.quantidade, i.valor AS preco_unitario, (i.valor * i.quantidade) AS subtotal
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.cliente_id
INNER JOIN Itens_Pedido i ON p.pedido_id = i.pedido_id
INNER JOIN Pizzas pz ON i.pizza_id = pz.pizza_id;


DROP VIEW IF EXISTS vw_pedidos_total;
CREATE VIEW vw_pedidos_total AS
SELECT p.pedido_id, p.cliente_id, c.nome AS cliente, p.data, p.hora, SUM(i.valor * i.quantidade) AS valor_total
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.cliente_id
INNER JOIN Itens_Pedido i ON p.pedido_id = i.pedido_id
GROUP BY p.pedido_id, p.cliente_id, c.nome, p.data, p.hora;

DROP VIEW IF EXISTS vw_pedidos_qtd_pizzas;
CREATE VIEW vw_pedidos_qtd_pizzas AS
SELECT p.pedido_id, p.cliente_id, c.nome AS cliente, p.data, p.hora, SUM(i.quantidade) AS total_pizzas
FROM Pedidos p
INNER JOIN Clientes c ON p.cliente_id = c.cliente_id
INNER JOIN Itens_Pedido i ON p.pedido_id = i.pedido_id
GROUP BY p.pedido_id, p.cliente_id, c.nome, p.data, p.hora;

SELECT * FROM vw_pedidos_itens;
SELECT * FROM vw_pedidos_subtotal;
SELECT * FROM vw_pedidos_total;
SELECT * FROM vw_pedidos_qtd_pizzas;
