--Liste o nome, o RA, o e-mail e a data de nascimento dos alunos.
SELECT nome,ra,email,data_nasc FROM aluno;

--Liste o id, o nome e a descrição dos cursos pertencentes aos
--departamentos 2 ou 3.

SELECT id,nome,descricao FROM curso
WHERE id_dep IN (2,3);

--Liste o nome, data de nascimento, sexo e situação dos alunos do sexo
--feminino que que nasceram entre 2001 e 2002 e que estão na situação
--Cursando ou Formado.

SELECT nome,data_nasc,sexo,situacao FROM aluno
WHERE sexo = 'Feminino'
  AND data_nasc BETWEEN '01-01-2001' AND '31-12-2002'
  AND situacao IN('Matriculasdo','Formado');


--Liste o RA, nome, id do curso, ano e semestre de ingresso dos alunos
--com ano de ingresso maior ou igual ao primeiro semestre de 2002 e
--que estejam no curso 1 ou 3. Ordene por curso, seguido de ano e
--semestre de ingresso decrescentemente.

SELECT ra,nome,id_curso,ano,semestre_ingresso FROM aluno
WHERE (ano_ingresso > 2002 OR (ano_ingresso = 2002 AND semestre_ingresso >= 1))
  AND curso_id IN (1,3)
ORDER BY id_curso ASC, ano_ingresso DESC, semestre_ingresso DESC;

--Liste os nomes e RAs dos alunos que estão sem e-mails cadastrados.

SELECT nome, ra FROM aluno
WHERE email IS NULL;

--Liste os nomes e e-mails dos alunos cujos nomes começam com ‘Ca’ e
--que possuem e-mails cadastrados.

SELECT nome,email FROM aluno
WHERE nome LIKE 'Ca%'
  AND email IS NOT NULL;

--Liste os nomes dos alunos que tenham ‘li’ como o terceiro e quarto
--caracteres de seu nome ou que a penúltima letra do nome seja ‘r’.

SELECT mome FROM aluno
WHERE nome LIKE '__li%'
  OR nome LIKE '%r_';

--Exiba o tamanho do nome, os 5 primeiros caracteres do nome, o
--número de créditos e o id do departamento das disciplinas que
--tenham entre 60 e 80 créditos e que pertençam aos departamentos 2
--ou 3;

SELECT LENGTH(nome) AS tamanho_nome, SUBSTRING(nome(1,5)) AS primeira_5_letras , num_credito, , id_departamento
FROM disciplionas
WHERE creditos BETWEEN 60 AND 80
  AND id_dep IN (2,3);


--oncatene a sigla da disciplina com o seu nome, separando por um
--hífen. Chame a coluna de Sigla_Nome (Ex: “CAL1 – Cálculo 1”)


SELECT CONCAT(UPPER(sigla_disciplina), ' - ', nome_disciplina) AS sigla_nome FROM disciplina;


--Liste todas as colunas dos departamentos. Para os departamentos que
--não possuírem professor responsável, exiba “0” ao invés de nulo na
--coluna referente ao responsável.

SELECT  id,nome,COALESCE(id_prof,0) FROM departamento;



--Exiba o id do departamento, nome, salário e salário com aumento de
--30% (exibido como inteiro) para cada professor. Apelide a coluna de
--“Salário Reajustado” e ordene os resultados por departamento e, em
--seguida, por salário decrescentemente;

SELECT id_departamento,nome,salario, CAST(salario*1.3 AS INTEGER) AS salario_reajuste FROM professor
ORDER BY id_departamento, salario DESC;

--Liste a sigla, nome, créditos e o número de aulas relativos das
--disciplinas. O número de aulas deve ser calculado conforme a tabela a
--seguir e, caso não se enquadre em nada, o número de aulas deve ser 0.

SELECT sigla_disciplina, nome, creditos,
  CASE 
    WHEN creditos = 40  THEN 2
    WHEN creditos = 50  THEN 3
    WHEN creditos = 60  THEN 4
    WHEN creditos = 100 THEN 5
    ELSE 0
  END AS num_aulas
FROM disciplina;




                                        










