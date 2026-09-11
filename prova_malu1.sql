create database prova_passeios;
-- O banco de dados foi criato com esse comando.

create table cliente(
	id serial primary key,
	nome varchar(80) not null,
	email varchar(120) not null unique,
	telefone char(11) not null unique
);

select * from cliente;
-- A tabela cliente foi criada e conferida com o comando select.

create table reserva(
	id serial primary key,
	data_reserva date not null,
	status varchar(20) not null,
	cliente_id int,
	foreign key (cliente_id) references cliente(id)
);

select * from reserva;
-- A tabela reserva foi criada e conferida com o comando select.

create table passeio(
	id serial primary key,
	nome varchar(100) not null,
	data_passeio date not null,
	duracao_hora int not null,
	vaga int not null
);

select * from passeio;
-- A tabela passeio foi criada e conferida com o comando select.

create table reserva_passeio(
	reserva_id int,
	passeio_id int,
	primary key (reserva_id, passeio_id),
	foreign key (reserva_id) references reserva(id),
	foreign key (passeio_id) references passeio(id)
);

select * from reserva_passeio;
-- A tabela reserva_passeio foi criada por existir uma relação de N:M e conferida com o comando select.

alter table cliente drop column telefone;
alter table cliente add column telefone varchar(20) not null;
--A coluna telefone já existia na tabela cliente, ela foi excluída e adicionada novamente com as correções.

alter table passeio drop column data_passeio;
alter table passeio add column data_hora_saida timestamp not null;
alter table passeio add column data_hora_retorno timestamp not null;
--A coluna data_passeio foi apagada da coluna passeio, as colunas data_hora_saida e data_hora_retorno foram adicionadas posteriormente.

alter table passeio add constraint passeio_vaga check (vaga >= 0); 
--Foi adicionado uma restrição para que não aceite valores negativos em passeio_vaga(desafio).

insert into cliente (nome, email, telefone)
values('Mariana Costa', 'mariana@email.com', '24999991111'),
('Rafael Martins', 'rafael@email.com', '24999992222'),
('Juliana Alves', 'juliana@email.com', '24999993333'),
('Felipe Rocha', 'felipe@email.com', '24999994444');
--Na tabela cliente os seguintes valores acimas foram inseridos.
select * from cliente;
--O comando select foi utilizado para conferir se os dados foram adicionados corretamente.

alter table reserva add column nome varchar(80) not null;
--Na tabela reserva a coluna nome foi adicionada para cumprir o comando do MiniMundo.
insert into reserva (data_reserva, status, cliente_id, nome)
values('2026-09-10', 'CONFIRMADA', 1, 'Mariana'),
('2026-09-11', 'CONFIRMADA', 2, 'Rafael'),
('2026-09-12', 'PENDENTE', 1, 'Mariana'),
('2026-09-13', 'CONFIRMADA', 3, 'Juliana'),
('2026-09-14', 'PENDENTE', 4, 'Felipe');
--Na tabela reserva os seguintes valores acimas foram inseridos.
select * from reserva;
--O comando select foi utilizado para conferir se os dados foram adicionados corretamente.

insert into passeio (nome, duracao_hora, vaga, data_hora_saida, data_hora_retorno)
values('Tour Histórico Imperial', 5, 30, '2026-10-10 08:00:00', '2026-10-10 13:00:00'),
('Trilha do Vale', 9, 20, '2026-10-15 07:00:00', '2026-10-15 16:00:00'),
('Circuito Cervejeiro', 8, 25, '2026-10-18 10:00:00', '2026-10-18 18:00:00'),
('Passeio Serra e Mirantes', 12, 18, '2026-10-25 06:30:00', '2026-10-25 18:30:00');
--Na tabela passeio os seguintes valores acimas foram inseridos.
select * from passeio;
--O comando select foi utilizado para conferir se os dados foram adicionados corretamente.

insert into reserva_passeio(reserva_id, passeio_id)
values(),
(),
(),
();















