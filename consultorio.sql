/* CRIACAO DO BANCO DE DADOS */
CREATE DATABASE consultorio;

USE consultorio;

/* CRIACAO DAS ESTRUTURAS DO BANCO DE DADOS */
CREATE TABLE tipo_pessoa (
  tipo_pessoa_id INT(3) NOT NULL AUTO_INCREMENT,
  descricao VARCHAR(20) NOT NULL,
  PRIMARY KEY (tipo_pessoa_id)
);

CREATE TABLE pessoa (
  pessoa_id INT(5) NOT NULL AUTO_INCREMENT,
  nome VARCHAR(80) NOT NULL,
  dt_nascimento DATE NOT NULL,
  logradouro VARCHAR(50) NOT NULL,
  numero VARCHAR(10) DEFAULT NULL,
  bairro VARCHAR(30) NOT NULL,
  cidade VARCHAR(40) NOT NULL,
  uf VARCHAR(2) NOT NULL,
  cep VARCHAR(9) NOT NULL,
  cns VARCHAR(20) NOT NULL,
  cpf VARCHAR(11),
  PRIMARY KEY (pessoa_id)
); 

CREATE TABLE pessoa_telefone (
  pessoa_fone_id INT(10) NOT NULL AUTO_INCREMENT,
  pessoa_id INT(5) NOT NULL,
  numero VARCHAR(15) NOT NULL,
  PRIMARY KEY (pessoa_fone_id),
  UNIQUE KEY uk_pt_pesid_tel (pessoa_id, numero),
  CONSTRAINT fk_pt_pesid FOREIGN KEY (pessoa_id) REFERENCES pessoa (pessoa_id)
);

CREATE TABLE pessoa_tipo (
   pessoa_tipo_id INT(5) NOT NULL AUTO_INCREMENT,
   pessoa_id INT(5) NOT NULL,
   tipo_pessoa_id INT(3) NOT NULL,
   PRIMARY KEY(pessoa_tipo_id),
   UNIQUE KEY uk_ptp_pesid_ctppes (pessoa_id, tipo_pessoa_id),
   CONSTRAINT fk_ptp_pes_id FOREIGN KEY (pessoa_id) REFERENCES pessoa (pessoa_id),
   CONSTRAINT fk_ptp_tppesid FOREIGN KEY (tipo_pessoa_id) REFERENCES tipo_pessoa (tipo_pessoa_id)
);

CREATE TABLE convenio (
   convenio_id INT(3) NOT NULL AUTO_INCREMENT,
   razao_social VARCHAR(80) NOT NULL,
   cnpj VARCHAR(14) NOT NULL,
   PRIMARY KEY(convenio_id)
);

CREATE TABLE procedimento (
   pro_id INT(5) NOT NULL AUTO_INCREMENT,
   descricao VARCHAR(50) NOT NULL,
   tipo VARCHAR(1) NOT NULL,
   aparelho VARCHAR(2),
   PRIMARY KEY(pro_id)
);

CREATE TABLE convenio_procedimento_valor (
	conv_proc_val_id INT(5) NOT NULL AUTO_INCREMENT,
    convenio_id INT(3) NOT NULL,
    pro_id INT(5) NOT NULL,
    valor DOUBLE(10,2) DEFAULT 0,
    PRIMARY KEY (conv_proc_val_id),
    UNIQUE KEY uk_cpv_convid_proid (convenio_id, pro_id),
    CONSTRAINT fk_cpv_conv_id FOREIGN KEY (convenio_id) REFERENCES convenio (convenio_id),
    CONSTRAINT fk_cpv_pro_id FOREIGN KEY (pro_id) REFERENCES procedimento (pro_id)
);

CREATE TABLE agendamento (
	agendamento_id INT(6) NOT NULL AUTO_INCREMENT,
    dt_agenda DATE NOT NULL,
    horario VARCHAR(5) NOT NULL,
    pessoa_id INT(5) NOT NULL,
    convenio_id INT(3) NOT NULL,
    med_pessoa_id INT(5) NOT NULL,
    pro_id INT(5) NOT NULL,
    valor DOUBLE(10,2) DEFAULT 0,
    chegou VARCHAR(1) DEFAULT 'N',
    realizado VARCHAR(1) DEFAULT 'N',
    faturado VARCHAR(1) DEFAULT 'N',
    PRIMARY KEY (agendamento_id),
    UNIQUE KEY uk_ag_dta_hor (dt_agenda, horario),
    CONSTRAINT fk_ag_pes_id FOREIGN KEY (pessoa_id) REFERENCES pessoa (pessoa_id),
    CONSTRAINT fk_ag_conv_id FOREIGN KEY (convenio_id) REFERENCES convenio (convenio_id),
    CONSTRAINT fk_ag_medpes_id FOREIGN KEY (med_pessoa_id) REFERENCES pessoa (pessoa_id),
    CONSTRAINT fk_ag_pro_id FOREIGN KEY (pro_id) REFERENCES procedimento (pro_id)
);

CREATE TABLE worklist_aparelhos (
	worklist_id INT(6) NOT NULL AUTO_INCREMENT,
    agendamento_id INT(6) NOT NULL,
    dt_exame DATE NOT NULL,
    paciente VARCHAR(80) NOT NULL,
    dt_nascimento DATE,
    convenio VARCHAR(80) NOT NULL,
    procedimento VARCHAR(100) NOT NULL,
    aparelho VARCHAR(2) NOT NULL,
    integrado VARCHAR(1) DEFAULT 'N',
    PRIMARY KEY (worklist_id)
);

CREATE TABLE integracao_aparelhos (
	integracao_id INT(6) NOT NULL AUTO_INCREMENT,
    worklist_id INT(6) NOT NULL,
    dt_realizacao DATE,
    PRIMARY KEY (integracao_id)
);

/* INSERINDO REGISTROS NAS ESTRUTURAS */
INSERT INTO tipo_pessoa (descricao) VALUES ('COLABORADOR');
INSERT INTO tipo_pessoa (descricao) VALUES ('MEDICO');
INSERT INTO tipo_pessoa (descricao) VALUES ('PACIENTE');

INSERT INTO pessoa 
	(nome, dt_nascimento, logradouro, numero, bairro, cidade, uf, cep, cns, cpf)
VALUES 
	('Ana Maria', '1976-06-14', 'Alameda Dom Pedro I', '432', 'Independência', 'São Paulo', 'SP', '04470-010', '230099165770018','18233799157');
    
INSERT INTO pessoa 
	(nome, dt_nascimento, logradouro, numero, bairro, cidade, uf, cep, cns, cpf)
VALUES 
	('Marilda Dutra', '1979-01-23', 'Rua Adolfo Belini', '621', 'São Francisco', 'São Paulo', 'SP', '01005-020', '778693370540008','24698752183');    
    
INSERT INTO pessoa 
	(nome, dt_nascimento, logradouro, numero, bairro, cidade, uf, cep, cns, cpf)
VALUES 
	('Acácio Moura', '1985-04-29', 'Avenida General Costa e Silva', '908', 'Vila Militar', 'São Paulo', 'SP', '06442-007', '234736304680008','71558660402');  

INSERT INTO pessoa 
	(nome, dt_nascimento, logradouro, numero, bairro, cidade, uf, cep, cns, cpf)
VALUES 
	('Gustavo Camilo', '1983-08-25', 'Avenida Siqueira Campos', '2784', 'Centro', 'Barueri', 'SP', '06411-210', '270832524070006','82251731717');

INSERT INTO pessoa 
	(nome, dt_nascimento, logradouro, numero, bairro, cidade, uf, cep, cns, cpf)
VALUES 
	('José de Souza', '1991-03-17', 'Avenida João Paulo II', '3425', 'Oliveira', 'São Pedro', 'SP', '06172-200', '169963985310004','94652218800');
    
INSERT INTO pessoa_telefone (pessoa_id, numero) VALUES (1, '(11) 3235-4567');
INSERT INTO pessoa_telefone (pessoa_id, numero) VALUES (2, '(11) 3212-3456');
INSERT INTO pessoa_telefone (pessoa_id, numero) VALUES (3, '(11) 3879-2123');
INSERT INTO pessoa_telefone (pessoa_id, numero) VALUES (4, '(11) 3902-9856');
INSERT INTO pessoa_telefone (pessoa_id, numero) VALUES (5, '(11) 3574-9271');
INSERT INTO pessoa_telefone (pessoa_id, numero) VALUES (1, '(11) 3213-5890');
 
INSERT INTO pessoa_tipo (pessoa_id, tipo_pessoa_id) VALUES (1, 2);
INSERT INTO pessoa_tipo (pessoa_id, tipo_pessoa_id) VALUES (2, 1);
INSERT INTO pessoa_tipo (pessoa_id, tipo_pessoa_id) VALUES (3, 2);
INSERT INTO pessoa_tipo (pessoa_id, tipo_pessoa_id) VALUES (4, 3);
INSERT INTO pessoa_tipo (pessoa_id, tipo_pessoa_id) VALUES (5, 3);

INSERT INTO convenio (razao_social, cnpj) VALUES ('UNIMED','88638266000105');
INSERT INTO convenio (razao_social, cnpj) VALUES ('AMIL','33202172000105');
INSERT INTO convenio (razao_social, cnpj) VALUES ('SULAMERICA','87015579000144');

INSERT INTO procedimento (descricao, tipo, aparelho) VALUES ('RAIO X DE TÓRAX', 'I', 'RX');
INSERT INTO procedimento (descricao, tipo, aparelho) VALUES ('ULTRASSONOGRAFIA DE ABDÔMEN TOTAL', 'I', 'US');
INSERT INTO procedimento (descricao, tipo) VALUES ('CONSULTA MÉDICA', 'C');

INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (1, 1, 50);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (2, 1, 52.5);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (3, 1, 51.45);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (1, 2, 65);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (2, 2, 62.6);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (3, 2, 61.30);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (1, 3, 90);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (2, 3, 91.2);
INSERT INTO convenio_procedimento_valor (convenio_id, pro_id, valor) VALUES (3, 3, 90.25);

INSERT INTO agendamento (dt_agenda, horario, pessoa_id, convenio_id, med_pessoa_id, pro_id) VALUES ('2019-01-15', '08:00', 4, 1, 1, 3);
INSERT INTO agendamento (dt_agenda, horario, pessoa_id, convenio_id, med_pessoa_id, pro_id) VALUES ('2019-01-15', '08:30', 5, 2, 1, 3);
INSERT INTO agendamento (dt_agenda, horario, pessoa_id, convenio_id, med_pessoa_id, pro_id) VALUES ('2019-01-15', '09:00', 4, 1, 3, 1);
INSERT INTO agendamento (dt_agenda, horario, pessoa_id, convenio_id, med_pessoa_id, pro_id) VALUES ('2019-01-15', '09:30', 5, 2, 3, 2);


-- Procedures
DELIMITER $$
CREATE PROCEDURE incluir_worklist(IN agend_id INT)
BEGIN
    -- Declaração das variáveis locais
    DECLARE v_dt_agenda DATE;
    DECLARE v_nome VARCHAR(100);
    DECLARE v_dt_nascimento DATE;
    DECLARE v_convenio VARCHAR(100);
    DECLARE v_descricao VARCHAR(255);
    DECLARE v_aparelho VARCHAR(100);
    /* 1. Passo: busca os dados do agendamento */
    SELECT a.dt_agenda
         , p.nome
         , p.dt_nascimento
         , c.razao_social
         , pr.descricao
         , pr.aparelho
    INTO v_dt_agenda
       , v_nome
       , v_dt_nascimento
       , v_convenio
       , v_descricao
       , v_aparelho
    FROM agendamento a
    INNER JOIN pessoa p ON p.pessoa_id = a.pessoa_id
    INNER JOIN convenio c ON c.convenio_id = a.convenio_id
    INNER JOIN procedimento pr ON pr.pro_id = a.pro_id
    WHERE a.agendamento_id = agend_id;
    -- Aqui você pode usar as variáveis (INSERT em outra tabela, etc.)    
    INSERT INTO worklist_aparelhos (agendamento_id, dt_exame, paciente, dt_nascimento, convenio, procedimento, aparelho)
		VALUES (agend_id, @dt_agenda, @nome, @dt_nascimento, @convenio, @descricao, @aparelho);
END $$	  
DELIMITER ;

DELIMITER $$
CREATE PROCEDURE confirmar_realizacao_exame (IN workl_id INT)
BEGIN
      SELECT wa.agendamento_id
         , cpv.valor
	  INTO @agend_id
         , @valor
      FROM worklist_aparelhos wa
           INNER JOIN agendamento a ON a.agendamento_id = wa.agendamento_id
           INNER JOIN convenio_procedimento_valor cpv ON cpv.pro_id = a.pro_id AND cpv.convenio_id = a.convenio_id
	 WHERE wa.worklist_id = workl_id;
     
    UPDATE agendamento a
       SET a.realizado = 'S'
         , a.valor = @valor
	 WHERE a.agendamento_id = @agend_id;
END $$	  
DELIMITER ;

CALL incluir_worklist(3);

SELECT * FROM worklist_aparelhos;

CALL confirmar_realizacao_exame(1);

SELECT * FROM agendamento;

SELECT * FROM convenio_procedimento_valor cpv WHERE cpv.pro_id = 1 AND cpv.convenio_id = 1;

TRUNCATE worklist_aparelhos;

ALTER TABLE worklist_aparelhos AUTO_INCREMENT = 1;
