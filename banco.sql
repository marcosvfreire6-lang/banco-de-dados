
--1.CRIAR BANCO DE DADOS--
CREATE TABLE EscolaDB;

--2. SELECIONAR O BANCO-- 
USE ESCOLADB;

--3. CRIAR A TABELA DE TURMAS-- 
CREATE TABLE TURMAS(
ID INT PRIMARY KEY IDENTITY (1,1), -- AUTO INCREMENTO
nome VARCHAR (50) NOT NULL,
TURNO VARCHAR (10)
);


--4. CRIAR A TABELA DE TURMAS--
CREATE TABLE ALUNOS(
ID INT PRIMARY KEY IDENTITY (1,1),
NOME VARCHAR (80) NOT NULL, 
EMAIL VARCHAR (100) UNIQUE, 
TURMA_ID INT
--CRIANDO O RELACIONAMENTO--
FOREIGN KEY (TURMA_ID) REFERENCES TURMAS (ID)
);

--5. Adicionar itens nas tabelas (ddl)--
INSERT INTO Turmas (nome, turno) VALUES ('progamador full stack','Manhã');
INSERT INTO Turmas (nome, turno) VALUES ('progamador full stack','Manhã');

INSERT INTO ALUNOS (nome, email, turma_id) VALUES ('Marcos', 'marcos.v.freire6@aluno.senai.br', 1);
INSERT INTO  ALUNOS (nome, email, turma_id) VALUES ('Vitor', 'vitor.g.lima@aluno.senai.br', 1);
INSERT INTO  ALUNOS (nome, email, turma_id) VALUES ('Savio', 'savio.h.barbosa@aluno.senai.br', 2);

--6. Mostrar as duas tabelas (juntas)--

SELECT Alunos.nome AS ‘Nome do aluno’,
Alunos.email AS ‘E-MAIL’,
I Turmas.nome AS ‘Nome da turma’,
Turmas turno AS ‘Turno’,