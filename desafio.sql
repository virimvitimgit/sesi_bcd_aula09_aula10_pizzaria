--Desafio 1

USE Pizzaria;

DROP PROCEDURE IF EXISTS pedidoDeUmItem;

DELIMITER $$

CREATE PROCEDURE pedidoDeUmItem(
    IN cli_id INT, 
    IN piz_id INT, 
    IN qtd INT
)
BEGIN
    DECLARE valor_preco DECIMAL(8, 2);
    DECLARE valor_total DECIMAL(8, 2);
    DECLARE valor_pedido_id INT;

    SELECT valor INTO valor_preco 
    FROM Pizzas 
    WHERE pizza_id = piz_id;

    SET valor_total = valor_preco * qtd;

    INSERT INTO Pedidos (cliente_id, data, hora, valor) 
    VALUES (cli_id, CURDATE(), CURTIME(), valor_total);

    SET valor_pedido_id = LAST_INSERT_ID();

    INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) 
    VALUES (valor_pedido_id, piz_id, qtd, valor_preco);
END $$

DELIMITER ;

CALL pedidoDeUmItem(96, 41, 1);

CALL pedidoDeUmItem(105, 39, 2);

CALL pedidoDeUmItem(93, 11, 1);
CALL pedidoDeUmItem(93, 14, 2);


--Desafio 2

USE Pizzaria;

DROP TRIGGER IF EXISTS tr_atualiza_valor_pedido;

DELIMITER $$

CREATE TRIGGER tr_atualiza_valor_pedido
AFTER INSERT ON Itens_Pedido
FOR EACH ROW
BEGIN
    UPDATE Pedidos 
    SET valor = (SELECT SUM(valor * quantidade) FROM Itens_Pedido WHERE pedido_id = NEW.pedido_id)
    WHERE pedido_id = NEW.pedido_id;
END $$

DELIMITER ;

INSERT INTO Pedidos (cliente_id, data, hora, valor) VALUES (14, CURDATE(), CURTIME(), null);
SET @p1 = LAST_INSERT_ID();
INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) VALUES 
(@p1, 3, 2, (SELECT valor FROM Pizzas WHERE pizza_id = 3)),
(@p1, 16, 1, (SELECT valor FROM Pizzas WHERE pizza_id = 16));

INSERT INTO Pedidos (cliente_id, data, hora, valor) VALUES (23, CURDATE(), CURTIME(), null);
SET @p2 = LAST_INSERT_ID();
INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) VALUES 
(@p2, 39, 2, (SELECT valor FROM Pizzas WHERE pizza_id = 39)),
(@p2, 20, 1, (SELECT valor FROM Pizzas WHERE pizza_id = 20));

INSERT INTO Pedidos (cliente_id, data, hora, valor) VALUES (27, CURDATE(), CURTIME(), null);
SET @p3 = LAST_INSERT_ID();
INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) VALUES 
(@p3, 11, 1, (SELECT valor FROM Pizzas WHERE pizza_id = 11)),
(@p3, 22, 2, (SELECT valor FROM Pizzas WHERE pizza_id = 22));

SELECT * FROM Pedidos WHERE pedido_id IN (@p1, @p2, @p3);