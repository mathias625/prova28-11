DROP DATABASE IF EXISTS bibli;
CREATE DATABASE bibli;
USE bibli;

CREATE TABLE aluno(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    turma VARCHAR(50) NOT NULL
);

CREATE TABLE sala(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    capacidade varchar(50)
);

CREATE TABLE reservas(
    id INT AUTO_INCREMENT PRIMARY KEY,
    data_reserva date,
    horario varchar(50),
    id_aluno int,
    id_sala int,
    
    FOREIGN KEY (id_aluno) REFERENCES aluno(id),
    FOREIGN KEY (id_sala) REFERENCES sala(id)
);

INSERT INTO aluno VALUES
 (DEFAULT, 'lucas', '2-ANO-B'), 
 (DEFAULT, 'victoria', '2-ANO-A'), 
 (DEFAULT, 'tereza', '2-ANO-B'); 

INSERT INTO sala VALUES 
 (DEFAULT, '3-ANO', '20'),      
 (DEFAULT, '2-ANO-B', '30'),    
 (DEFAULT, '2-ANO-A', '20');    


INSERT INTO reservas (data_reserva, horario, id_aluno, id_sala) VALUES
 ('2025-04-15', '14:30:00', 1, 1), 
 ('2025-08-08', '16:00:00', 2, 2), 
 ('2025-10-24', '19:45:00', 1, 3);


 SELECT *, COUNT(*) FROM reservas
INNER JOIN sala
GROUP BY sala.nome

SELECT *, COUNT(*) FROM reservas
INNER JOIN aluno
GROUP BY aluno.nome



 
 
 
