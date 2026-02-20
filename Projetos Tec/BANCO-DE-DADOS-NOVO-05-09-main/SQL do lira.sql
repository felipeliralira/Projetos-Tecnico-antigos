create table tb_LIVRO(
cod_livro int auto_increment,
valor decimal(10,2) not null,
ano_publicacao int not null,
categoria varchar(25) not null,
titulo varchar(50) not null,
isbn integer not null,
autor varchar(25) not null,
cod_editora int not null,
primary key(cod_livro)
);

create table tb_EDITORA(
cod_editora int auto_increment,
telefone1 varchar(14) not null,
telefone2 varchar(14),
email varchar(50) not null,
nome_contato varchar (50) not null,
primary key(cod_editora)
);

