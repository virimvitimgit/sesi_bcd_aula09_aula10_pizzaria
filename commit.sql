USE Pizzaria;

DROP PROCEDURE IF EXISTS pedidoTresItensCommit;

DELIMITER $$

CREATE PROCEDURE pedidoTresItensCommit(
    IN cli_id INT,
    IN piz_id1 INT, IN qtd1 INT,
    IN piz_id2 INT, IN qtd2 INT,
    IN piz_id3 INT, IN qtd3 INT
)
BEGIN
    DECLARE preco1 DECIMAL(8, 2);
    DECLARE preco2 DECIMAL(8, 2);
    DECLARE preco3 DECIMAL(8, 2);
    DECLARE total DECIMAL(8, 2);
    DECLARE novo_pedido_id INT;
    DECLARE erro_sql TINYINT DEFAULT FALSE;

    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION SET erro_sql = TRUE;

    START TRANSACTION;

    SELECT valor INTO preco1 FROM Pizzas WHERE pizza_id = piz_id1;
    SELECT valor INTO preco2 FROM Pizzas WHERE pizza_id = piz_id2;
    SELECT valor INTO preco3 FROM Pizzas WHERE pizza_id = piz_id3;

    SET total = (preco1 * qtd1) + (preco2 * qtd2) + (preco3 * qtd3);

    INSERT INTO Pedidos (cliente_id, data, hora, valor)
    VALUES (cli_id, CURDATE(), CURTIME(), total);

    SET novo_pedido_id = LAST_INSERT_ID();

    INSERT INTO Itens_Pedido (pedido_id, pizza_id, quantidade, valor) VALUES
    (novo_pedido_id, piz_id1, qtd1, preco1),
    (novo_pedido_id, piz_id2, qtd2, preco2),
    (novo_pedido_id, piz_id3, qtd3, preco3);

    IF erro_sql = FALSE THEN
        COMMIT;
        SELECT 'Transação efetivada com sucesso (COMMIT)' AS Resultado;
    ELSE
        ROLLBACK;
        SELECT 'Erro na transação, alterações desfeitas (ROLLBACK)' AS Resultado;
    END IF;
END $$

DELIMITER ;

CALL pedidoTresItensCommit(1, 1, 1, 2, 2, 3, 1);

SELECT * FROM Pedidos ORDER BY pedido_id DESC LIMIT 1;
SELECT * FROM Itens_Pedido WHERE pedido_id = (SELECT MAX(pedido_id) FROM Pedidos);
