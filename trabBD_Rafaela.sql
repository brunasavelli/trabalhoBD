CREATE DATABASE universidade;
USE universidade;

CREATE TABLE universidade.Departamento (
Cod_Departamento INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Nome_Departamento VARCHAR(30)
);

CREATE TABLE universidade.Professor (
Cod_Professor INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
Status VARCHAR (30),
Cod_Departamento INT,
Nome_Professor VARCHAR(50),
Sobrenome_Professor VARCHAR(50),
FOREIGN KEY (Cod_Departamento) REFERENCES Departamento (Cod_Departamento) 
);

CREATE TABLE universidade.Curso (
Cod_Curso INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Nome_Curso VARCHAR(50),
Cod_Departamento INT,
FOREIGN KEY (Cod_Departamento) REFERENCES Departamento (Cod_Departamento)
);

CREATE TABLE universidade.Turma(
Cod_Turma INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Data_inicio date,
Data_fim date,
Num_Alunos INT,
Periodo VARCHAR(30),
Cod_Curso INT,
FOREIGN KEY (Cod_Curso) REFERENCES Curso (Cod_Curso)
);

CREATE TABLE universidade.Aluno(
RA INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
Nome_Aluno VARCHAR(50),
Sobrenome_Aluno VARCHAR(50),
Cod_Curso INT,
Status VARCHAR(30),
Telefone VARCHAR(30),
CPF VARCHAR(30),
Cod_Turma INT,
Contato VARCHAR(120),
Sexo VARCHAR(1),
Filiacao VARCHAR(100),
Rua VARCHAR(100),
Num INT,
CEP VARCHAR(20),
FOREIGN KEY (Cod_Curso) REFERENCES Curso (Cod_Curso),
FOREIGN KEY (Cod_Turma) REFERENCES Turma (Cod_Turma)
);

INSERT INTO universidade.Departamento 
(Cod_Departamento, Nome_Departamento) VALUES
(1, 'Computação'),
(2, 'Engenharia'),
(3, 'Administração');

INSERT INTO universidade.Curso 
(Nome_Curso, Cod_Departamento) VALUES
('Sistemas de Informação', 1),
('Ciência da Computação', 1),
('Engenharia Civil', 2),
('Engenharia Mecânica', 2),
('Administração', 3);

INSERT INTO universidade.Professor 
(Status, Cod_Departamento, Nome_Professor, Sobrenome_Professor) VALUES
('Ativo', 1, 'Andre', 'Silva'),
('Ativo', 1, 'Eliane', 'Oliveira'),
('Ativo', 2, 'Fernando', 'Silva'),
('Ativo', 2, 'Daniela', 'Santos'),
('Ativo', 3, 'Luana', 'Costa');

INSERT INTO universidade.Turma
(Data_inicio, Data_fim, Num_Alunos, Periodo, Cod_Curso) VALUES
('2026-02-09', '2026-06-30', 30, 'Manhã', 1),
('2026-02-09', '2026-06-30', 28, 'Noite', 1),
('2026-02-09', '2026-06-30', 35, 'Manhã', 2),
('2026-02-09', '2026-06-30', 25, 'Noite', 3),
('2026-02-09', '2026-06-30', 40, 'Noite', 5);

INSERT INTO universidade.Aluno
(Nome_Aluno, Sobrenome_Aluno, Cod_Curso, Status, Telefone, CPF, Cod_Turma, Contato, Sexo, Filiacao, Rua, Num, CEP) VALUES
('Rafaela', 'Antunes', 1, 'Ativo', '19997125732', '50675399842', 1, 'rafaela@gmail.com', 'F', 'Rafael Antunes', 'Rua Professora Celeste', 138, '13060-700'),
('Bruna', 'Savelli', 1, 'Ativo', '19988937456', '60987633902', 1, 'bruna@gmail.com', 'F', 'Renata Savelli', 'Rua Bernardo Antonio', 300, '13140-001'),
('Matheus', 'Chagas', 1, 'Ativo', '19999098833', '50987345677', 2, 'matheus@gmail.com', 'M', 'Selma Chagas', 'Rua José Julião', 340, '13040-102'),
('Carla', 'Oliveira', 2, 'Ativo', '19973456722', '48900877632', 3, 'carla@gmail.com', 'F', 'Joana Oliveira', 'Rua Diana Gomes', 103, '13140-003'),
('Daniel', 'Pereira', 2, 'Ativo', '199877543290', '67832900873', 3, 'daniel@gmail.com', 'M', 'Pedro Pereira', 'Rua Eliane Bezerra', 100, '13140-004'),
('Eduarda', 'Lima', 3, 'Ativo', '1998335621', '49808732248', 4, 'eduarda@gmail.com', 'F', 'Marcia Lima', 'Rua Filipinas', 115, '13140-005'),
('Felipe', 'Costa', 3, 'Ativo', '19970943355', '588907766129', 4, 'felipe@gmail.com', 'M', 'Sandra Costa', 'Rua Georgia Matao', 106, '13140-006'),
('Gabriela', 'Almeida', 5, 'Ativo', '19988009326', '49087655432', 5, 'gabriela@gmail.com', 'F', 'Paula Almeida', 'Rua Henrique Paulo', 117, '13140-007'),
('Henrique', 'Martins', 5, 'Ativo', '19976654911', '50678911234', 5, 'henrique@gmail.com', 'M', 'Lucia Martins', 'Rua Israel Valentim', 128, '13140-008'),
('Isabela', 'Rocha', 1, 'Ativo', '19988098433', '4908876543', 2, 'isabela@gmail.com', 'F', 'Marina Rocha', 'Rua Joao Miguel', 139, '13140-009');
