drop database if exists festa1;
create database festa1;
use festa1;

create table cliente (
   idCliente int auto_increment primary key,
   nomeCliente varchar(50) not null,
   emailCliente varchar(30) not null
);

-- CRUD CLIENTES

INSERT INTO cliente (idCliente, nomeCliente, emailCliente) 
VALUES
(1, 'Guilherme', 'guigua@gmail.com'),
(2, 'Augusto', 'gutooo@gmail.com'),
(3, 'Eric', 'ericwallis@gmail.com'),
(4, 'Lucas', 'lucasss@gmail.com'),
(5, 'Ismael', 'ismaelkuxu@gmail.com'),
(6, 'Renan', 'renanbarbosa@gmail.com');

select * from cliente;

-- FIM CRUD

create table endereco (
   idEndereco int auto_increment primary key,
   logradouro varchar(30) not null,
   cep varchar(15) not null,
   bairro varchar(30)
);

-- CRUD ENDERECO

INSERT INTO endereco (idEndereco, logradouro, cep, bairro) 
VALUES
(1, 'Rua Valentino Letellier', '07512-234', 'Morro Doce'),
(2, 'Rua das Acácias', '12345-678', 'Jardim Primavera'),
(3, 'Avenida Brasil', '98765-432', 'Centro'),
(4, 'Travessa da Paz', '23456-789', 'Vila Nova'),
(5, 'Praça da Liberdade', '34567-890', 'Liberdade'),
(6, 'Alameda dos Anjos', '45678-901', 'Céu Azul'),
(7, 'Estrada do Sol', '56789-012', 'Bairro Alto'),
(8, 'Rua Toni Glaud', '07512-234', 'Barra Funda');

select * from endereco;

-- FIM CRUD

create table residencia(
   idResidencia int auto_increment primary key,
   idCliente int not null,  
   nomeResidencia varchar(50) not null,
   idEndereco int not null,
   foreign key (idCliente) references cliente(idCliente),  
   foreign key (idEndereco) references endereco(idEndereco)  
);

-- CRUD RESIDENCIA

INSERT INTO residencia (idResidencia, idCliente, nomeResidencia, idEndereco) 
VALUES
(1, 1, 'Jardim Inga', 1),
(2, 2, 'Casa 15, Condominio Solar', 2),
(3, 3, 'APTO 104, Bloco B', 3),
(4, 4, 'Cobertura 21, Torre Leste', 4),
(5, 5, 'Loja 5, Shopping Center', 5),
(6, 6, 'Cobertura 2, Bloco B', 6);

select * from residencia;
select 
t1.idEndereco, t2.nomeCliente, t3.logradouro,
t3.bairro, t3.cep, t1.nomeResidencia as Complemento, t2.emailCliente
from residencia as t1
inner join cliente as t2 on t1.idCliente = t2.idCliente
inner join endereco as t3 on  t1.idEndereco = t3.idEndereco 
where t2.idCliente = t1.idCliente;
 
 -- FIM CRUD
 
create table tema(
   idTema int primary key auto_increment,
   nomeTema varchar(50) not null
);

 -- CRUD TEMA
 
 INSERT INTO tema(nomeTema)
 values('Naruto'), ('Dragon Ball'), ('Homem Aranha'), ('Superman'), ('Batman'), ('The Flash');
 
 select * from tema;
 
 -- FIM CRUD
create table item_Tema(
   idItem int primary key auto_increment,
   idTema int not null,
   nomeItem varchar(50) not null
);
 
-- CRUD ITEM TEMA

insert into item_Tema(idTema, nomeItem)
values (1, 'Sharigan'), (1, 'Kunai'), (1, 'Bakugan'), (1, 'Rinnegan'), (1, 'Jiraya'),
	   (2, 'Esferas do Dragão'), (2, 'Kamehameha'), (2, 'Genki Dama'), (2, 'Dragon Radar'), 
       (3, 'Teia'), (3, 'Mary Jane'), (3, 'Duende Verde'), (3, 'Venom'), (3, 'Tio Ben'),
       (4, 'Kryptonita'), (4, 'Fortaleza da Solidão'), (4, 'Clark Kent'), (4, 'Lois Lane'),
       (5, 'Laboratório S.T.A.R.'), (5, 'Harrison Wells'), (5, 'Iris West'), (5, 'Barry Allen');
        

select * from item_Tema;

select 
t1.idItem, t2.nomeTema, t1.nomeItem 
from item_Tema as t1
inner join tema as t2 on t1.idTema = t2.idTema;

-- FIM CRUD

create table festa(
   idFesta int primary key auto_increment,
   idCliente int not null,  
   idTema int not null,     
   idEndereco int not null, 
   foreign key (idCliente) references cliente(idCliente),
   foreign key (idTema) references tema(idTema),
   foreign key (idEndereco) references endereco(idEndereco),
   dataFesta date,
   valorFesta decimal(10,2)
);

-- CRUD FESTA

-- INSERT
-- SELECT COM INNER JOIN
-- UPDATE
-- DELETE

-- CRUD FIM