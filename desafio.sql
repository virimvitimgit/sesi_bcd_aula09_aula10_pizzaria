USE Pizzaria;

DROP PROCEDURE IF EXISTS pedidoItem;

DELIMITER $$

CREATE PROCEDURE pedidoItem(
    IN cliente_id INT, 
    IN pizza_id INT, 
    IN quantidade INT
)
BEGIN
    DECLARE valor_preco DECIMAL(8, 2);
    DECLARE valor_total DECIMAL(8, 2);
    DECLARE valor_pedido_id INT;

    SELECT valor INTO valor_preco 
    FROM Pizzas 
    WHERE Pizzas.pizza_id = pizza_id;

    SET valor_total = valor_preco * quantidade;

    INSERT INTO Pedidos (cliente_id, data, hora, valor) 
    VALUES (cliente_id, CURDATE(), CURTIME(), valor_total);

    SET valor_pedido_id = LAST_INSERT_ID();

    INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) 
    VALUES (valor_pedido_id, pizza_id, quantidade, valor_preco);

END $$

DELIMITER ;

CALL pedidoItem(96, 41, 1);

CALL pedidoItem(105, 39, 2);

CALL pedidoItem(93, 11, 1);
CALL pedidoItem(93, 14, 2);