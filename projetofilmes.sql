CREATE DATABASE projetofilmes;

USE projetofilmes;

CREATE TABLE filmes(
	id_filme int primary key auto_increment,
    Nomefilme varchar(20),
	Diretor varchar (30),
    Ano date,
    NotaIMDB decimal(3,1)
);

CREATE TABLE avaliacao(
	id int primary key auto_increment,
    id_filme int,
    MinhaNota decimal (3,1),
    Recomendado varchar (3),
    Comentario varchar(50),
    FOREIGN KEY (id_filme) REFERENCES filmes(id_filme)
);

select * from filmes;
Select * from avaliacao;

ALTER TABLE filmes MODIFY COLUMN Ano YEAR;
ALTER TABLE filmes ADD COLUMN CapaFilme varchar(255);

UPDATE filmes
SET CapaFilme = 'https://i.imgur.com/NI1Ff5q.png'
WHERE id_filme = 1;
    
    