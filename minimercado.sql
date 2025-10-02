CREATE DATABASE minimercado;

USE minimercado;

CREATE TABLE cliente (
  cpf_cliente VARCHAR(11) NOT NULL,
  nome VARCHAR(80) NOT NULL,
  endereco VARCHAR(80) NOT NULL,
  PRIMARY KEY (cpf_cliente)
);

INSERT INTO cliente VALUES 
('11122233370','manuel barbosa','avenida rui barbosa, número 435, jardim aeroporto, são paulo'),
('22233344480','joana nascimento','avenida 7, numero 1765, alvorada, são paulo'),
('44422211110','leandro goes','alameda 25, número 324, fortaleza, são paulo'),
('55588833320','carlos lacerda','travessa milênio, número 134, celina, são paulo'),
('77766699940','paulo carvalho','praça centenário, número 500, california, são paulo');

CREATE TABLE produto (
  codigo_produto INT(5) NOT NULL AUTO_INCREMENT,
  descricao VARCHAR(40) NOT NULL,
  quantidade_estoque DOUBLE(10,1) NOT NULL DEFAULT '0.0',
  PRIMARY KEY (codigo_produto)
); 

INSERT INTO produto VALUES 
(1,'arroz pct 5 kg',100.0),
(2,'feijão pct 2 kg',50.0),
(3,'macarrão pct 1 kg',80.0),
(4,'molho de tomate',40.0),
(5,'sal pct 500 gr',100.0);

CREATE TABLE compra (
  codigo_compra INT(11) NOT NULL AUTO_INCREMENT,
  data DATE NOT NULL,
  cpf_cliente VARCHAR(11) NOT NULL,
  PRIMARY KEY (codigo_compra),
  KEY fk_compra_cpf_cliente (cpf_cliente),
  CONSTRAINT fk_compra_cpf_cliente FOREIGN KEY (cpf_cliente) REFERENCES cliente (cpf_cliente)
);

INSERT INTO compra VALUES 
(1,'2019-10-01','77766699940'),
(2,'2019-10-10','44422211110');

CREATE TABLE compra_produto (
  id_compra_produto INT(11) NOT NULL AUTO_INCREMENT,
  codigo_compra INT(11) NOT NULL,
  codigo_produto INT(5) NOT NULL,
  quantidade DOUBLE(10,1) NOT NULL DEFAULT '1.0',
  preco DOUBLE(10,2) NOT NULL,
  PRIMARY KEY (id_compra_produto),
  KEY fk_compprod_codigo_compra (codigo_compra),
  KEY fk_compprod_codigo_produto (codigo_produto),
  CONSTRAINT fk_compprod_codigo_compra FOREIGN KEY (codigo_compra) REFERENCES compra (codigo_compra),
  CONSTRAINT fk_compprod_codigo_produto FOREIGN KEY (codigo_produto) REFERENCES produto (codigo_produto)
); 

INSERT INTO compra_produto VALUES 
(1,1,1,2.0,8.90),
(2,1,2,2.0,5.40),
(3,2,3,1.0,2.45),
(4,2,4,2.0,3.30),
(5,2,5,1.0,4.70);



-- Procedures
DELIMITER $$
CREATE PROCEDURE selecionar_produtos(IN quantidade INT)
BEGIN
  SELECT * FROM produto
  LIMIT quantidade;
END $$
DELIMITER ;

CALL selecionar_produtos(2);

DELIMITER $$
CREATE PROCEDURE verificar_quantidade_produtos(OUT quantidade INT)
BEGIN
  SELECT COUNT(*) INTO quantidade FROM produto;
END $$
DELIMITER ; 

CALL verificar_quantidade_produtos(@total);
SELECT @total;

DELIMITER $$
CREATE PROCEDURE elevar_ao_quadrado(INOUT numero INT)
BEGIN
  SET numero = numero * numero;
END $$
DELIMITER ;

SET @valor = 5;
CALL elevar_ao_quadrado(@valor);
SELECT @valor;


--  FUNÇÕES  --
-- Desabilitar função determinística 
SET GLOBAL log_bin_trust_function_creators = 1;

DELIMITER $$
CREATE FUNCTION fnc_multiplica (a INT, b INT)
RETURNS INT
BEGIN
	SET @r = a * b;
    RETURN @r;
END $$
DELIMITER ;

SELECT fnc_multiplica (8, 10) resultado;


-- Função para calcular total dos produtos com seus preços
DELIMITER $$
CREATE FUNCTION fnc_preco_total (vl_unitario DOUBLE, quantidade DOUBLE)
RETURNS DOUBLE
BEGIN
	SET @r = vl_unitario * quantidade;
    RETURN @r;
END $$
DELIMITER ;

SELECT cp.*
	, fnc_preco_total(cp.preco, cp.quantidade) preco_total
    FROM compra_produto cp;


-- Função para calcular valor total da compra
DELIMITER $$
CREATE FUNCTION fnc_valor_compra (cod_compra DOUBLE)
RETURNS DOUBLE
BEGIN
	DECLARE total_compra DOUBLE;
    SET total_compra = (SELECT SUM(fnc_preco_total(cp.quantidade, cp.preco))
		FROM compra_produto cp
        WHERE cp.codigo_compra = cod_compra);
	RETURN total_compra;
END $$
DELIMITER ;

SELECT fnc_valor_compra(1) total_compra;


-- Views - agenda 4
CREATE OR REPLACE VIEW cliente_vw as
SELECT nome, endereco
FROM cliente;
-- Consulta da view cliente_wm
SELECT * FROM cliente_vw;
-- Cosulta de quais coluinas estão na view
DESCRIBE cliente_vw;
-- Atualização de uma view
UPDATE cliente_vw
SET nome_cliente = 'manoel barbosa' 
WHERE nome_cliente = 'manuel barbosa';
-- Alterar uma view
ALTER VIEW cliente_vw as 
SELECT nome_cliente, endereco_cliente
FROM cliente
ORDER BY nome_cliente;

-- Criando um novo usuário com privilégios limitados
CREATE USER 'novousuario'@'localhost' IDENTIFIED BY 'password';
-- Excluir um usuário
drop user 'novousuario'@'localhost';  -- usuário excluido

-- Outro usuário
CREATE USER teste@localhost IDENTIFIED BY '12345';
-- Habitando privilégios de select e update
GRANT SELECT, UPDATE ON minimercado.cliente_vw TO teste@localhost;
-- Atualizar os privilégios
FLUSH PRIVILEGES;

-- Verificação de usuários
SELECT user, host FROM mysql.user;


