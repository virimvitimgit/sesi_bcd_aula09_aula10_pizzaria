USE Pizzaria;

INSERT INTO Clientes (nome, logradouro, numero, complemento, bairro, referencia) 
VALUES ("Gaspar Oliveira", "Rua Alcides Postali", 21, null, "São Dimas", "Ao lado da igreja");

SET @id_gaspar = LAST_INSERT_ID();

INSERT INTO Telefones (cliente_id, telefone) 
VALUES (@id_gaspar, "19 99898-1141");

INSERT INTO Pedidos (cliente_id, data, hora, valor) 
VALUES (@id_gaspar, CURDATE(), CURTIME(), null);

SET @pedido1 = LAST_INSERT_ID();

INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) VALUES
(@pedido1, (SELECT pizza_id FROM Pizzas WHERE nome = "Margherita"), 1, (SELECT valor FROM Pizzas WHERE nome = "Margherita")),
(@pedido1, (SELECT pizza_id FROM Pizzas WHERE nome = "Napolitana"), 2, (SELECT valor FROM Pizzas WHERE nome = "Napolitana"));

UPDATE Pedidos 
SET valor = (SELECT SUM(valor * quantidade) FROM Itens_Pedido WHERE pedido_id = @pedido1) 
WHERE pedido_id = @pedido1;

INSERT INTO Pizzas (nome, descricao, valor) 
VALUES ("A moda do chef", "Molho de tomate, palmito macio em rodelas, coberto com catupiry, frango desfiado, ovos, carne seca, oregano e queijo", 41.90);

INSERT INTO Pedidos (cliente_id, data, hora, valor) 
VALUES (@id_gaspar, CURDATE(), CURTIME(), null);

SET @pedido2 = LAST_INSERT_ID();

INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) 
VALUES (@pedido2, (SELECT pizza_id FROM Pizzas WHERE nome = "A moda do chef"), 2, (SELECT valor FROM Pizzas WHERE nome = "A moda do chef"));

UPDATE Pedidos 
SET valor = (SELECT SUM(valor * quantidade) FROM Itens_Pedido WHERE pedido_id = @pedido2) 
WHERE pedido_id = @pedido2;

UPDATE Itens_Pedido 
SET quantidade = 3 
WHERE pedido_id = @pedido2 AND pizza_id = (SELECT pizza_id FROM Pizzas WHERE nome = "A moda do chef");

INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) 
VALUES (@pedido2, (SELECT pizza_id FROM Pizzas WHERE nome = "Margherita"), 1, (SELECT valor FROM Pizzas WHERE nome = "Margherita"));

UPDATE Pedidos 
SET valor = (SELECT SUM(valor * quantidade) FROM Itens_Pedido WHERE pedido_id = @pedido2) 
WHERE pedido_id = @pedido2;
