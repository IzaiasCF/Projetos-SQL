create database banco;
use banco;

create table cliente (
cpf varchar(11),
nome varchar(80),
logradouro varchar(80),
numero varchar(10),
bairro varchar(50),
cidade varchar(50),
uf varchar(2),
cep varchar(8),
constraint pk_cliente primary key (cpf)
);

create table agencia (
codigo varchar(10),
nome varchar(80) not null,
constraint pk_agencia primary key (codigo)
);

create table cliente_telefone (
cliente_telefone_id int(10) auto_increment,
telefone varchar(12) not null,
cpf varchar(11) not null,
constraint pk_cliente_telefone
primary key (cliente_telefone_id),
constraint fk_ct_cpf
foreign key (cpf)
references cliente (cpf),
constraint uk_ct_fone_cpf
unique key (telefone, cpf)
);

create table conta (
numero int(10),
saldo decimal(10,2) default 0,
codigo varchar(10) not null,
constraint pk_conta
primary key (numero),
constraint fk_conta_codigo
foreign key (codigo)
references agencia (codigo)
);

create table conta_cliente (
conta_cliente_id int(10) auto_increment,
numero int(10) not null,
cpf varchar(11) not null,
constraint pk_conta_cliente
primary key (conta_cliente_id),
constraint fk_cc_numero
foreign key (numero)
references conta (numero),
constraint fk_cc_cpf
foreign key (cpf)
references cliente (cpf),
constraint uk_cc_numero_cpf
unique key (numero, cpf)
);

show tables;
describe conta;