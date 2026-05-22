CREATE TABLE Biblioteca (
	id_biblioteca INT NOT NULL AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	cidade VARCHAR(50) NOT NULL,
	PRIMARY KEY (id_biblioteca)
);

CREATE TABLE Categoria (
	id_categoria INT NOT NULL AUTO_INCREMENT,
	descricao VARCHAR(100) NOT NULL,
	PRIMARY KEY (id_categoria)
);

CREATE TABLE Livro (
	isbn INT NOT NULL AUTO_INCREMENT,
	titulo VARCHAR(100) NOT NULL,
	ano INT NOT NULL,
	editora VARCHAR(100) NOT NULL,
	id_categoria INT NOT NULL,
	id_biblioteca INT NOT NULL,

	PRIMARY KEY (isbn),

	FOREIGN KEY (id_categoria)
	REFERENCES Categoria(id_categoria),

	FOREIGN KEY (id_biblioteca)
	REFERENCES Biblioteca(id_biblioteca)
);

CREATE TABLE Autor (
	id_autor INT NOT NULL AUTO_INCREMENT,
	nome VARCHAR(100) NOT NULL,
	nacionalidade VARCHAR(50) NOT NULL,
	PRIMARY KEY (id_autor)
);

CREATE TABLE Livro_Autor (
	isbn INT NOT NULL,
	id_autor INT NOT NULL,

	PRIMARY KEY (isbn, id_autor),

	FOREIGN KEY (isbn)
	REFERENCES Livro(isbn),

	FOREIGN KEY (id_autor)
	REFERENCES Autor(id_autor)
);

-- INSERTS BIBLIOTECA
INSERT INTO Biblioteca (nome, cidade) VALUES
('Biblioteca Central', 'Taquaritinga'),
('Biblioteca Municipal', 'Catanduva'),
('Biblioteca Escolar', 'Araraquara'),
('Biblioteca Universitaria', 'Ribeirao Preto'),
('Biblioteca Comunitaria', 'Jaboticabal');

-- INSERTS CATEGORIA
INSERT INTO Categoria (descricao) VALUES
('Romance'),
('Modernismo'),
('Realismo'),
('Regionalismo'),
('Poesia');

-- INSERTS AUTOR
INSERT INTO Autor (nome, nacionalidade) VALUES
('Machado de Assis', 'Brasileiro'),
('Clarice Lispector', 'Brasileira'),
('Jorge Amado', 'Brasileiro'),
('Graciliano Ramos', 'Brasileiro'),
('Carlos Drummond de Andrade', 'Brasileiro');

-- INSERTS LIVRO
INSERT INTO Livro (titulo, ano, editora, id_categoria, id_biblioteca) VALUES
('Dom Casmurro', 1899, 'Editora Garnier', 3, 1),
('A Hora da Estrela', 1977, 'Rocco', 2, 2),
('Capitaes da Areia', 1937, 'Companhia das Letras', 4, 3),
('Vidas Secas', 1938, 'Record', 4, 4),
('Alguma Poesia', 1930, 'Companhia das Letras', 5, 5);

-- INSERTS LIVRO_AUTOR
INSERT INTO Livro_Autor (isbn, id_autor) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);