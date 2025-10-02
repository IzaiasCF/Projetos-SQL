CREATE DATABASE imobiliaria;

USE imobiliaria;

CREATE TABLE sindico (
  matricula INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(80) DEFAULT NULL,
  endereco VARCHAR(80) DEFAULT NULL,
  telefone VARCHAR(15) DEFAULT NULL,
  PRIMARY KEY (matricula)
);

INSERT INTO sindico (nome, endereco, telefone) VALUES
('Antonio Carlos','Avenida Santos Dummont, número 789, Califórnia, São Paulo','(11) 3456-6787'),
('Sidnei Delgado','Alameda XV de Novembro, número 123, Jockey Club, São Paulo','(11) 3452-4562');

CREATE TABLE condominio (
  codigo INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(50) DEFAULT NULL,
  endereco VARCHAR(80) DEFAULT NULL,
  matricula_sind INT DEFAULT NULL,
  PRIMARY KEY (codigo),
  CONSTRAINT fk_cond_sindico FOREIGN KEY (matricula_sind) REFERENCES sindico(matricula)
);

INSERT INTO condominio (nome, endereco, matricula_sind) VALUES
('Condomínio São Paulo','Alameda Getúlio Vargas, número 897, Centro, São Paulo',1),
('Condomínio Brasil','Avenida General Gusmão, número 453, Penha, São Paulo',2);


CREATE TABLE apartamento (
  numero VARCHAR(5) NOT NULL,
  tipo VARCHAR(20) DEFAULT NULL,
  codigo_cond INT DEFAULT NULL,
  valor DECIMAL(10,2) DEFAULT 0.00,
  PRIMARY KEY (numero),
  CONSTRAINT fk_ap_cond FOREIGN KEY (codigo_cond) REFERENCES condominio(codigo)
);

INSERT INTO apartamento VALUES
('A101','Padrão',1,100000.00),
('A201','Padrão',1,115000.00),
('A301','Padrão',1,125000.00),
('A401','Padrão',1,135000.00),
('B101','Padrão',2,200000.00),
('A501','Cobertura',1,150000.00),
('B201','Padrão',2,215000.00),
('B301','Padrão',2,225000.00),
('B401','Padrão',2,235000.00),
('B501','Cobertura',2,250000.00);

CREATE TABLE garagem (
  numero INT NOT NULL AUTO_INCREMENT,
  tipo VARCHAR(20) DEFAULT NULL,
  numero_ap VARCHAR(5) DEFAULT NULL,
  PRIMARY KEY (numero),
  CONSTRAINT fk_gar_apartamento FOREIGN KEY (numero_ap) REFERENCES apartamento(numero)
);

INSERT INTO garagem (tipo, numero_ap) VALUES
('Padrão','A101'),
('Padrão','A201'),
('Padrão','A301'),
('Padrão','A401'),
('Coberta','A501'),
('Padrão','B101'),
('Padrão','B101'),
('Padrão','B201'),
('Padrão','B201'),
('Padrão','B301'),
('Padrão','B301'),
('Padrão','B401'),
('Padrão','B401'),
('Coberta','B501'),
('Coberta','B501');

CREATE TABLE proprietario (
  rg VARCHAR(15) NOT NULL,
  nome VARCHAR(80) DEFAULT NULL,
  telefone VARCHAR(15) DEFAULT NULL,
  email VARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (rg)
);

INSERT INTO proprietario VALUES
('12345678-0','Carlos Eduardo','(11) 3256-7890','carloseduardoead@email.com.br'),
('32145678-4','Oswaldo Lima','(11) 2314-9876','oswaldolimaead@email.com.br'),
('32156788-0','Pedro Castro','(11) 3452-8743','pedroead@email.com.br'),
('46536267-3','Maria Luiza','(11) 2345-1627','marialuizaead@email.com.br'),
('54367281-2','Joana Darc','(11) 4563-2315','joanadarcead@email.com.br'),
('74853928-2','Benedito Goes','(11) 3427-4132','beneditogoesead@email.com.br'),
('76534126-4','Matheus Henrique','(11) 2234-1123','matheushenriqueead@email.com.br'),
('98635314-5','Augusto Silva','(11) 4122-2134','augustosilvaead@email.com.br'),
('99987271-1','Marcos Vinícius','(11) 2124-2427','marcosviniciusead@email.com.br');

CREATE TABLE proprietario_apartamento (
  prop_ap_id INT NOT NULL AUTO_INCREMENT,
  numero_ap VARCHAR(5) DEFAULT NULL,
  rg_prop VARCHAR(15) DEFAULT NULL,
  PRIMARY KEY (prop_ap_id),
  CONSTRAINT fk_pa_apartamento FOREIGN KEY (numero_ap) REFERENCES apartamento(numero),
  CONSTRAINT fk_pa_proprietario FOREIGN KEY (rg_prop) REFERENCES proprietario(rg)
);

INSERT INTO proprietario_apartamento (numero_ap, rg_prop) VALUES
('A101','12345678-0'),
('A201','32145678-4'),
('A301','32156788-0'),
('A401','46536267-3'),
('A501','54367281-2'),
('B101','74853928-2'),
('B201','76534126-4'),
('B301','98635314-5'),
('B401','99987271-1'),
('B501','99987271-1');


-- Inicio da atividade - TI_agenda1
DELIMITER //
CREATE PROCEDURE atualizar_valor_apartamentos (
    IN condominio_id INT,
    IN percentual_aumento DECIMAL(5,2)
)
BEGIN
    UPDATE apartamento
    SET valor = valor + (valor * percentual_aumento / 100)
    WHERE codigo_cond = condominio_id;
END //
DELIMITER ;

CALL atualizar_valor_apartamentos(1, 10);
SELECT numero, valor FROM apartamento WHERE codigo_cond = 1;


DELIMITER //
CREATE PROCEDURE efetivar_compra_apartamento (
    IN novo_rg_prop VARCHAR(15),
    IN numero_apartamento VARCHAR(5)
)
BEGIN
    INSERT INTO proprietario_apartamento (numero_ap, rg_prop)
    VALUES (numero_apartamento, novo_rg_prop);
END //
DELIMITER ;

CALL efetivar_compra_apartamento('54367281-2', 'b201');
SELECT * FROM proprietario_apartamento WHERE numero_ap = 'b201';


-- Buscas de procedures - ChatGPT
SET @db_name = 'imobiliaria';   -- deve ficar entre aspas simples

SELECT CONCAT('-- Procedure: ', ROUTINE_NAME, '\n',
              '-- Criada em: ', CREATED, '\n',
              '-- Última alteração: ', LAST_ALTERED, '\n\n',
              ROUTINE_DEFINITION, '\n\n',
              '--------------------------------------------------------\n'
       ) AS procedure_info
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_TYPE = 'PROCEDURE'
  AND ROUTINE_SCHEMA = @db_name
ORDER BY ROUTINE_NAME;


-- Exercício 01: função que mostra nome do síndico.
DELIMITER //
CREATE FUNCTION obter_nome_sindico (matricula INT) RETURNS VARCHAR(80)
DETERMINISTIC  -- sem esse parâmetro, apresenta erro
BEGIN
	DECLARE nome VARCHAR(80);
    -- Buscar nome do síndico com base matrícula:
    SELECT p.nome INTO nome FROM sindico AS p WHERE p.matricula = matricula;
    RETURN nome;
END //
DELIMITER ;

-- Retorno da função "obter_nome_sindico".
-- Mostrando: nome, endereço do condomínio e nome do síndico:
SELECT
	p.nome AS nome_condominio,
    p.endereco AS endereco_condominio,
    obter_nome_sindico(p.matricula_sind) AS nome_sindico
FROM condominio AS p;    


-- Exercício 02: função que calcula taxa de condomínio.
-- Parâmetros: identificador do apartamento e percentual aplicado ao valor para calcular a taxa.
DELIMITER //
CREATE FUNCTION calcular_taxa_condominio (numero VARCHAR(5), percentual DECIMAL(5,2)) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN 
	DECLARE valor DECIMAL(10,2);
    -- Buscar valor do apartamento:
    SELECT p.valor INTO valor FROM apartamento AS p WHERE p.numero = numero;
    -- Calcular taxa de condonínio com base no valor do apartamento e percentual:
    RETURN valor * (percentual / 100);
END //
DELIMITER ;
    
-- Retorno da função "calcular_taxa_condominio".
-- Definindo percentual de 5% para cálculo da taxa de condomínio:
SELECT
	numero,
    valor,
    calcular_taxa_condominio(numero, 5) AS taxa_condominio
FROM apartamento WHERE codigo_cond = 1;



-- Atividade agenda 3
-- EXERCÍCIO 1 – trigger para garagem coberta:

DELIMITER //
CREATE TRIGGER trg_inserir_garagem_coberta
AFTER INSERT ON apartamento
FOR EACH ROW
BEGIN
    -- verifica se o apartamento é do tipo cobertura:
    IF NEW.tipo = 'cobertura' THEN
        INSERT INTO garagem (tipo, numero_ap)
        VALUES ('coberta', NEW.numero);
    END IF;
END;
//
DELIMITER ;

-- Inserir apartamento cobertura:
INSERT INTO apartamento (numero, tipo, codigo_cond, valor)
VALUES ('C601', 'cobertura', 1, 300000.00);

-- Verificar garagem criada:
SELECT * FROM garagem WHERE numero_ap = 'C601';



-- EXERCÍCIO 2 – Trigger para desvalorizar apartamento ao perder garagem:

DELIMITER //
CREATE TRIGGER trg_desvalorizar_apto_sem_garagem
AFTER DELETE ON garagem
FOR EACH ROW
BEGIN
		-- reduz valor do apartamento em 30% quando garagem for excluída:
   		UPDATE apartamento
   		SET valor = valor * 0.7
   		WHERE numero = OLD.numero_ap;
END;
//
DELIMITER ;

-- Excluir garagem vinculada:
DELETE FROM garagem WHERE numero_ap = 'C601';
-- Verificar valor após exclusão da garagem:
SELECT * FROM apartamento WHERE numero = 'C601';



-- ATIVIDADE AGENDA 4 - TI

-- 1 - View com nome e telefone dos síndicos de cada condomínio
CREATE OR REPLACE VIEW vw_sindicos_condominio AS
SELECT 
    c.nome AS nome_condominio,
    s.nome AS nome_sindico,
    s.telefone AS telefone_sindico
FROM condominio c
-- sugestão de I.A.: JOIN
JOIN sindico s ON c.matricula_sind = s.matricula;

-- TESTE
SELECT * FROM vw_sindicos_condominio;


-- 2 - View com total de apartamentos por condomínio
CREATE OR REPLACE VIEW vw_total_apartamentos AS
SELECT 
    c.nome AS nome_condominio,
    COUNT(a.numero) AS total_apartamentos
FROM condominio c
LEFT JOIN apartamento a ON c.codigo = a.codigo_cond
GROUP BY c.nome;

-- TESTE
SELECT * FROM vw_total_apartamentos;


-- 3 - Criar usuário e conceder privilégios
CREATE USER 'consulta'@'localhost' IDENTIFIED BY '12345';

GRANT SELECT ON imobiliaria.vw_sindicos_condominio TO 'consulta'@'localhost';
GRANT SELECT ON imobiliaria.vw_total_apartamentos TO 'consulta'@'localhost';

FLUSH PRIVILEGES;

-- TESTE
SELECT * FROM vw_sindicos_condominio;


-- 4 -Ccriar uma tabela morador associada ao apartamento
CREATE TABLE morador (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    idade INT,
    numero_ap VARCHAR(5) NOT NULL,
    FOREIGN KEY (numero_ap) REFERENCES apartamento(numero)
);

-- Inserindo os dados
INSERT INTO morador (nome, idade, numero_ap) VALUES
('João Silva', 35, 'A101'),
('Maria Silva', 33, 'A101'),
('Pedro Castro Filho', 10, 'A301'),
('Marcos Vinícius', 45, 'B501'),
('Carla Vinícius', 42, 'B501'),
('Luana Vinícius', 18, 'B501');

-- Criando a view
CREATE OR REPLACE VIEW vw_residentes_apartamento AS
SELECT 
    a.numero AS numero_apartamento,
    c.nome AS nome_condominio,
    COUNT(m.id) AS quantidade_moradores
FROM apartamento a
JOIN condominio c ON a.codigo_cond = c.codigo
LEFT JOIN morador m ON a.numero = m.numero_ap
GROUP BY a.numero, c.nome;

-- TESTE
SELECT * FROM vw_residentes_apartamento;
