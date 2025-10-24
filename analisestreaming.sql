create database analisestreaming;
use analisestreaming;

create table if not exists streamings (
    ID int auto_increment primary key,
    Titulo varchar(255) not null,
    Tipo enum('Filme', 'Serie') not null,
    Ano int,
    Minutos int,
    Classificacao varchar(10),
    Diretor varchar(255),
    Elenco text
);

create table if not exists generos (
	ID_Genero int,
    Nome_Genero varchar(100) not null unique
);

create table if not exists usuarios (
	ID_Usuario int auto_increment primary key,
    Nome_Usuario varchar(100) not null,
    Data_Registro date
);

create table if not exists avaliacoes (
    ID_Avaliacao int auto_increment primary key,
    ID_Conteudo int,
    ID_Usuario int,
    Nota decimal(2,1) check (Nota >= 0 and Nota <= 10),
    Data_Avaliacao date,
    foreign key (ID_Conteudo) references streamings(ID),
    foreign key (ID_Usuario) references usuarios(ID_Usuario)
);

insert ignore into generos (Nome_Genero) values
('Acao'), ('Aventura'), ('Comedia'), ('Drama'), ('Ficcao Cientifica'),
('Terror'), ('Documentario'), ('Animacao'), ('Suspense'), ('Romance');

insert ignore into usuarios (Nome_Usuario, Data_Registro) values
('Ana Silva', '2022-01-15'),
('Bruno Costa', '2022-03-20'),
('Carlos Mendes', '2022-05-10'),
('Diana Pereira', '2022-07-01'),
('Eduardo Santos', '2022-09-12');

insert ignore into streamings (Titulo, Tipo, Ano, Minutos, Classificacao, Diretor, Elenco) values
('O Senhor dos Aneis A Sociedade do Anel', 'Filme', 2001, 178, 'Livre', 'Peter Jackson', 'Elijah Wood, Ian McKellen, Viggo Mortensen'),
('Stranger Things', 'Serie', 2016, null, '14', 'Irmaos Duffer', 'Millie Bobby Brown, David Harbour, Winona Ryder'),
('A Origem', 'Filme', 2010, 148, '12', 'Christopher Nolan', 'Leonardo DiCaprio, Joseph Gordon-Levitt, Elliot Page'),
('Game of Thrones', 'Serie', 2011, null, '16', 'David Benioff, D.B. Weiss', 'Emilia Clarke, Kit Harington, Peter Dinklage'),
('Interestelar', 'Filme', 2014, 169, '10', 'Christopher Nolan', 'Matthew McConaughey, Anne Hathaway, Jessica Chastain'),
('Breaking Bad', 'Serie', 2008, null, '16', 'Vince Gilligan', 'Bryan Cranston, Aaron Paul, Anna Gunn'),
('Matrix', 'Filme', 1999, 136, '14', 'Lana Wachowski, Lilly Wachowski', 'Keanu Reeves, Laurence Fishburne, Carrie-Anne Moss'),
('The Office', 'Serie', 2005, null, '12', 'Greg Daniels', 'Steve Carell, John Krasinski, Jenna Fischer'),
('Vingadores Ultimato', 'Filme', 2019, 181, '12', 'Anthony Russo, Joe Russo', 'Robert Downey Jr., Chris Evans, Mark Ruffalo'),
('Friends', 'Serie', 1994, null, '10', 'David Crane, Marta Kauffman', 'Jennifer Aniston, Courteney Cox, Lisa Kudrow');

insert ignore into avaliacoes (ID_Conteudo, ID_Usuario, Nota, Data_Avaliacao) values
(1, 1, 9.5, '2023-01-20'),
(2, 2, 8.8, '2023-02-15'),
(3, 3, 9.2, '2023-03-10'),
(4, 4, 9.0, '2023-04-05'),
(5, 5, 9.7, '2023-05-01'),
(1, 2, 9.0, '2023-06-01'),
(2, 3, 8.5, '2023-07-11'),
(3, 4, 8.9, '2023-08-22'),
(4, 5, 9.1, '2023-09-03'),
(5, 1, 9.8, '2023-10-14'),
(6, 1, 9.6, '2023-01-25'),
(7, 2, 8.7, '2023-02-20'),
(8, 3, 7.5, '2023-03-15'),
(9, 4, 9.3, '2023-04-10'),
(10, 5, 8.0, '2023-05-05');

-- Filmes mais bem avaliados
select s.Titulo, avg(a.Nota) as Media_Nota, count(a.ID_Avaliacao) as Numero_Avaliacoes
from streamings s
join avaliacoes a on s.ID = a.ID_Conteudo
group by s.ID, s.Titulo
order by Media_Nota desc
limit 5;

-- Avaliações por usuário
select u.Nome_Usuario, count(a.ID_Avaliacao) as Numero_Avaliacoes
from usuarios u
left join avaliacoes a on u.ID_Usuario = a.ID_Usuario
group by u.ID_Usuario, u.Nome_Usuario
order by Numero_Avaliacoes desc;
