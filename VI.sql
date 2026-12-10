CREATE DATABASE hospital;
USE hospital;


CREATE TABLE convenio (
    id_convenio INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);


CREATE TABLE especialidade (
    id_especialidade INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE medico (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    id_especialidade INT,
    FOREIGN KEY (id_especialidade)
    REFERENCES especialidade(id_especialidade)
);


CREATE TABLE paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE consulta (
    id_consulta INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT,
    id_medico INT,
    id_convenio INT,
    valor DECIMAL(10,2),
    status VARCHAR(30),
    FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente),
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico),
    FOREIGN KEY (id_convenio) REFERENCES convenio(id_convenio)
);

CREATE TABLE quarto (
    id_quarto INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50)
);

CREATE TABLE internacao (
    id_internacao INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT,
    id_quarto INT,
    id_convenio INT,
    valor_diaria DECIMAL(10,2),
    FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente),
    FOREIGN KEY (id_quarto) REFERENCES quarto(id_quarto),
    FOREIGN KEY (id_convenio) REFERENCES convenio(id_convenio)
);

CREATE TABLE medicamento (
    id_medicamento INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100)
);

CREATE TABLE prescricao (
    id_prescricao INT AUTO_INCREMENT PRIMARY KEY,
    id_consulta INT,
    id_medicamento INT,
    FOREIGN KEY (id_consulta) REFERENCES consulta(id_consulta),
    FOREIGN KEY (id_medicamento) REFERENCES medicamento(id_medicamento)
);


INSERT INTO convenio (nome) VALUES
('Unimed Saúde'),
('Amil Saúde'),
('Bradesco Saúde'),
('SulAmérica'),
('NotreDame');


INSERT INTO especialidade (nome) VALUES
('Cardiologia'),
('Cardiologia Pediátrica'),
('Dermatologia'),
('Pediatria'),
('Ortopedia');


INSERT INTO medico (nome, id_especialidade) VALUES
('Carlos Silva', 1),
('Mariana Souza', 2),
('Pedro Santos', 3),
('Ana Oliveira', 4),
('Lucas Costa', 5);

INSERT INTO paciente (nome) VALUES
('Maria Silva'),
('Marcos Santos'),
('João Silva'),
('Mariana Costa'),
('Miguel Oliveira'),
('Ana Souza');


INSERT INTO consulta
(id_paciente, id_medico, id_convenio, valor, status) VALUES
(1, 1, 1, 250.00, 'Realizada'),
(2, 2, 2, 300.00, 'Finalizada'),
(3, 3, 3, 180.00, 'Realizada'),
(4, 4, 1, 200.00, 'Agendada'),
(5, 5, 4, 220.00, 'Realizada'),
(6, 1, 2, 250.00, 'Finalizada');


INSERT INTO quarto (tipo) VALUES
('Apartamento'),
('UTI'),
('Enfermaria'),
('Apartamento'),
('UTI');

INSERT INTO internacao
(id_paciente, id_quarto, id_convenio, valor_diaria) VALUES
(1, 1, 1, 500.00),
(2, 2, 2, 1200.00),
(3, 3, 3, 300.00),
(4, 4, 1, 550.00),
(5, 5, 4, 1500.00),
(6, 2, 2, 1300.00);

INSERT INTO medicamento (nome) VALUES
('Dipirona'),
('Paracetamol'),
('Ibuprofeno'),
('Dipirona Sódica'),
('Paracetamol 500mg');

INSERT INTO prescricao (id_consulta, id_medicamento) VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 1),
(3, 4),
(5, 2),
(6, 5);