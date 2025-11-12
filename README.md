## Exercícios MySql - TII12

- Liste o nome completo e o id_aluno de todos os estudantes cadastrados, ordenando pelo nome do aluno.

```sql
SELECT nome, id_aluno FROM tb_alunos ORDER BY nome;
```
![img](image.png)


***

- Quais são as siglas e os nome_curso de todos os cursos que possuem exatamente 1200 horas de carga_horaria
  
  ```sql
    SELECT sigla, nome_curso FROM tb_cursos WHERE carga_horaria = 1200;
  
  ```
  ![img](image-1.png)

  ***

- Exiba o nome e a especialidade de todos os docentes que são especializados em 'Programação'.
- 
```sql
SELECT nome, especialidade FROM tb_docentes WHERE especialidade = "Programação";
```

![img](image-2.png)

***

- Liste o id_sala, numero_sala e capacidade de todas as salas que são do tipo 'TEORICA'.


```sql
SELECT id_sala, numero_sala, capacidade FROM tb_salas WHERE tipo = "TEORICA";
```
![img](image-4.png)

***

- Quais são as sigla_turma que ocorrem no turno 'TARDE'?

```sql
SELECT sigla_turma FROM tb_turmas WHERE turno = "TARDE";
```

![img](image-5.png)

***

- Encontre o id_aluno e o nome do aluno cujo ID é 149.

```sql
SELECT id_aluno, nome FROM tb_alunos WHERE id_aluno = 149;
```

![img](image-6.png)

***

-  Liste o nome_sala e o numero_sala de todas as salas que têm uma capacidade máxima de 30.
-  
```sql
SELECT nome_sala, numero_sala FROM tb_salas WHERE capacidade = 30;
```

![img](image-7.png)

***

-  Quais cursos (apenas a sigla) têm 1000 horas de carga horária?

```sql
SELECT sigla FROM tb_cursos WHERE carga_horaria = 1000;
```

![img](image-8.png)

***

-  Liste o nome dos alunos cujo nome começa com a letra 'W'.

```sql
SELECT nome FROM tb_alunos WHERE nome LIKE "W%";
```

![img](image-9.png)

***

-  Exiba o nome e a especialidade do docente com id_docente igual a 7.

```sql
SELECT nome, especialidade FROM tb_docentes WHERE id_docente = 7;
```

![img](image-10.png)

***

-  Liste todas as siglas de turmas que têm o turno 'NOITE' e cujo id_curso_fk é 2 (TII).

```sql
SELECT sigla_turma FROM tb_turmas WHERE turno = 'NOITE' AND id_curso_fk = 2;
```

![img](image-11.png)

***

- Liste o nome de todos os alunos que nasceram exatamente em doze de março de dois mil e cinco.

```sql
SELECT nome FROM tb_alunos WHERE data_nascimento = "2005-03-12";
```

![img](image-12.png)

***

- Quais turmas (siglas) foram alocadas no Lab de Hardware?

```sql
SELECT sigla_turma FROM tb_turmas WHERE id_sala_fk = 6; 
```

![img](image-13.png)

***

- Liste o id_curso e o nome_curso de todos os cursos, exceto aqueles com carga_horaria menor ou igual 800 horas.

```sql
SELECT id_curso, nome_curso FROM tb_cursos WHERE carga_horaria != 800;
```

![img](image-14.png)

***

- Liste os nomes de todos os docentes que não são especializados em 'Enfermagem'.
- 
```sql
SELECT nome FROM tb_docentes WHERE especialidade != "Enfermagem";
```

![img](image-15.png)

***

## Parte 2: Questões Moderadas (JOINs Simples)
- Liste o nome e o id_aluno de todos os alunos que estão matriculados na turma com id_turma_fk igual a 17 (ENF01). (Use tb_alunos e tb_aluno_turma).
```sql
SELECT aluno.nome, aluno.id_aluno FROM tb_aluno_turma as aluno_turma inner join tb_alunos as aluno ON aluno_turma.id_aluno_fk = aluno.id_aluno WHERE aluno_turma.id_turma_fk = 17; 
```

![img](image-16.png)

***

- Qual é o nome do curso correspondente ao id_curso = 10?
  
```sql
SELECT nome_curso FROM tb_cursos WHERE id_curso = 10;
```

![img](image-17.png)

***

- Liste o nome dos docentes que estão qualificados para o curso cujo id_curso_fk é 19.

```sql
SELECT docente.nome FROM tb_docente_curso as docente_curso INNER JOIN tb_docentes as docente ON docente_curso.id_docente_fk = docente.id_docente WHERE docente_curso.id_curso_fk = 19;  
```
![img](image-18.png)


***

- Encontre a sigla_turma e o turno de todas as turmas que estão alocadas na sala com id_sala_fk igual a 11 (Laboratório de Enfermagem).

```sql
SELECT turma.sigla_turma, turma.turno FROM tb_turmas as turma INNER JOIN tb_salas as sala ON turma.id_sala_fk  = sala.id_sala WHERE turma.id_sala_fk = 11;
```
![img](image-19.png)

***

- Liste a sigla do curso e o nome_curso para todas as turmas cujo id_turma esteja entre 56 e 60. (Use tb_turmas e tb_cursos).
  
```sql
SELECT curso.sigla, curso.nome_curso FROM tb_turmas as turma INNER JOIN tb_cursos as curso ON turma.id_curso_fk = curso.id_curso WHERE turma.id_turma BETWEEN 56 AND 60; 
```

![img](image-23.png)

***

- Liste a nome_sala e nome das turmas de todas as salas que são utilizadas por turmas do turno 'MANHA'.

```sql
SELECT salas.nome_sala, turma.sigla_turma FROM tb_turmas as turma INNER JOIN tb_salas as salas ON salas.id_sala = turma.id_sala_fk WHERE turma.turno = "MANHA";  
```

![img](image-21.png)

![img](image-22.png)

*** 

- Liste o id_docente e o nome dos professores que estão qualificados para o curso de 'Redes de Computadores' (id_curso = 5).

```sql
SELECT docente.id_docente, docente.nome FROM tb_docente_curso as docente_curso INNER JOIN tb_docentes as docente ON docente_curso.id_docente_fk = docente.id_docente WHERE id_curso_fk = 5;
```

![img](image-24.png)

***

- Liste o nome dos alunos que estão matriculados na turma de sigla 'SGT04'.

```sql
SELECT alunos.nome FROM tb_aluno_turma as alunos_turma INNER JOIN tb_alunos as alunos ON alunos_turma.id_aluno_fk = alunos.id_aluno INNER JOIN tb_turmas as turmas ON alunos_turma.id_turma_fk = turmas.id_turma WHERE turmas.sigla_turma = "SGT04";
```

![img](image-25.png)

***

- Encontre o nome_curso de todas as turmas que estão alocadas na sala 'Laboratório de Hardware'.

```sql
SELECT cursos.nome_curso FROM tb_turmas as turmas INNER JOIN tb_cursos as cursos ON turmas.id_curso_fk = cursos.id_curso INNER JOIN tb_salas as salas ON turmas.id_sala_fk = salas.id_sala WHERE salas.nome_sala = "Laboratório de Hardware"; 
```

![img](image-26.png)

***

- Liste o id_aluno_turma e o id_aluno_fk para todas as matrículas no ADM08.

```sql
SELECT aluno_turma.id_aluno_turma, aluno_turma.id_aluno_fk FROM tb_aluno_turma as aluno_turma INNER JOIN tb_turmas as turmas ON aluno_turma.id_turma_fk = turmas.id_turma WHERE turmas.sigla_turma = "ADM08";
```

![img](image-27.png)
![img](image-28.png)

***

## Parte 3: Questões Complexas (Multi-JOINs e Filtros Específicos)
 
- Liste o nome do aluno e a sigla_turma para todos os alunos que estão matriculados na turma TI25.

```sql
SELECT alunos.nome, turmas.sigla_turma FROM tb_aluno_turma as aluno_turma INNER JOIN tb_alunos as alunos ON aluno_turma.id_aluno_fk = alunos.id_aluno INNER JOIN tb_turmas as turmas ON aluno_turma.id_turma_fk = turmas.id_turma WHERE turmas.sigla_turma = "TI25";
```

![img](image-29.png)
![img](image-30.png)

***

- Encontre o nome do docente e o nome_curso para as associações onde o docente tem id_docente = 3.

```sql
SELECT docente.nome, curso.nome_curso FROM tb_docente_curso AS docente_curso INNER JOIN tb_docentes AS docente ON docente_curso.id_docente_fk = docente.id_docente INNER JOIN tb_cursos as curso ON docente_curso.id_curso_fk = curso.id_curso WHERE id_docente = 3
```

![img](image-31.png)

*** 

- Liste a sigla_turma e o nome_sala para as turmas do curso 'Administração' que estão alocadas em salas com capacidade igual a 40..

```sql
SELECT turma.sigla_turma, sala.nome_sala FROM tb_turmas as turma INNER JOIN tb_salas as sala ON turma.id_sala_fk = sala.id_sala INNER JOIN tb_cursos as curso ON turma.id_curso_fk = curso.id_curso WHERE curso.nome_curso = "Administração" AND sala.capacidade = 40;
```

![img](image-32.png)

***

- Liste o nome de todos os alunos que estão matriculados na turma TI26 OU na turma TI30.

```sql
SELECT aluno.nome FROM tb_aluno_turma AS aluno_turma INNER JOIN tb_alunos AS aluno ON aluno_turma.id_aluno_fk = aluno.id_aluno INNER JOIN tb_turmas as turma ON aluno_turma.id_turma_fk = turma.id_turma WHERE turma.sigla_turma = "TI26" OR turma.sigla_turma = "TI30";
```

![img](image-33.png)
![img](image-34.png)
![img](image-35.png)

***

- Liste os nomes de todas as salas que são do tipo 'LABORATORIO' E que possuem uma capacidade menor que 35.

```sql
SELECT salas.nome_sala FROM tb_salas as salas WHERE salas.tipo LIKE "Laboratorio%" AND capacidade < 35;
```

![img](image-36.png)

***

# Incompleto

- Liste o nome_curso de todos os cursos para os quais a docente 'Diana Prince' está qualificado.
```sql
SELECT curso.nome_curso FROM tb_docente_curso as docente_curso INNER JOIN tb_cursos as curso ON docente_curso.id_curso_fk = curso.id_curso INNER JOIN tb_docentes as docente ON docente_curso.id_docente_fk = docente.id_docente WHERE docente.nome = "Diana Prince"
```

![img](image-37.png)

***
- Qual é a sigla_turma e o nome_curso de todas as turmas que utilizam a sala 'Laboratório de Enfermagem'?

```sql
SELECT turma.sigla_turma, curso.nome_curso FROM tb_turmas as turma INNER JOIN tb_cursos as curso ON turma.id_curso_fk = curso.id_curso INNER JOIN tb_salas as sala ON turma.id_sala_fk = sala.id_sala WHERE sala.nome_sala = "Laboratório de Enfermagem";
```

![img](image-38.png)

***

- Liste o nome dos alunos que estão matriculados na turma 'TI29'.

```sql
SELECT aluno.nome FROM tb_aluno_turma as aluno_turma INNER JOIN tb_alunos as aluno ON aluno_turma.id_aluno_fk = aluno.id_aluno INNER JOIN tb_turmas as turma ON aluno_turma.id_turma_fk = turma.id_turma WHERE turma.sigla_turma = "TI29";
```

![img](image-39.png)
![img](image-40.png)

***

- Liste o nome do docente e a sigla do curso para as qualificações do docente com id_docente_fk = 5.
```sql
SELECT docente.nome, curso.sigla_curso FROM tb_docente_curso as docente_curso INNER JOIN tb_docentes as docente ON docente_curso.id_docente_fk = docente.id_docente INNER JOIN tb_cursos as curso ON docente_curso.id_curso_fk = curso.id_curso WHERE docente_curso.id_docente_fk = 5;
```

![img](image-41.png)

***
- Liste a sigla_turma e o nome_curso para as turmas que pertencem aos cursos TI (id_curso = 1) OU TII.

```sql
SELECT turma.sigla_turma, curso.nome_curso FROM tb_turmas as turma INNER JOIN tb_cursos as curso ON turma.id_curso_fk = curso.id_curso WHERE curso.sigla = "TI" OR curso.sigla = "TII"; 
```

![img](image-42.png)

***
- Liste o nome_curso de todos os cursos, excluindo 'Técnico em Informática' (id_curso = 1).

```sql
SELECT curso.nome_curso FROM tb_cursos as curso WHERE curso.nome_curso != "Técnico em Informática"; 
```

![img](image-43.png)

***

- Encontre o nome_sala e a sigla_turma para as turmas do turno 'NOITE' que estão alocadas em salas de tipo 'TEORICA'.

```sql
SELECT sala.nome_sala, turma.sigla_turma FROM tb_turmas as turma INNER JOIN tb_salas as sala ON turma.id_sala_fk = sala.id_sala WHERE turma.turno = "NOITE" AND sala.tipo = "TEORICA";
```

![img](image-44.png)

***

- Liste o nome do aluno e o id_turma_fk para as matrículas com id_aluno_fk igual a 40 (The Narrator).

```sql
SELECT aluno.nome, aluno_turma.id_turma_fk FROM tb_aluno_turma as aluno_turma INNER JOIN tb_alunos as aluno ON aluno_turma.id_aluno_fk = aluno.id_aluno WHERE aluno_turma.id_aluno_fk = 40;
```

![img](image-45.png)

***

- Liste a sigla_turma e o nome_curso para as turmas cujo curso tenha a carga_horaria de 800 horas.

```sql
SELECT turma.sigla_turma, curso.nome_curso FROM tb_turmas as turma INNER JOIN tb_cursos as curso ON turma.id_curso_fk = curso.id_curso WHERE curso.carga_horaria = 800;
```

![img](image-46.png)

***

- Encontre o nome e a especialidade do docente que tem o id_docente 11.

```sql
SELECT docente.nome, docente.especialidade FROM tb_docentes as docente WHERE docente.id_docente = 11;
```

![img](image-47.png)

***

- Liste a sigla_turma e o nome_curso para as turmas cujo turno é 'MANHA'. (Use tb_turmas e tb_cursos).

```sql
SELECT turma.sigla_turma, curso.nome_curso FROM tb_turmas as turma INNER JOIN tb_cursos AS curso ON turma.id_curso_fk = curso.id_curso WHERE turma.turno = "MANHA";
```

![img](image-48.png)
![img](image-49.png)


***
- Liste o nome_sala e o numero_sala para salas com capacidade diferente de 40.

```sql
SELECT sala.nome_sala, sala.numero_sala FROM tb_salas as sala WHERE sala.capacidade != 40;
```

![img](image-50.png)

***
- Liste o nome dos alunos que estão matriculados nas turmas que utilizam a sala de id_sala = 7. (Use tb_alunos, tb_aluno_turma, tb_turmas).

```sql
SELECT aluno.nome, FROM tb_aluno_turma as aluno_turma INNER JOIN tb_alunos as aluno ON aluno_turma.id_aluno_fk = aluno.id_aluno INNER JOIN tb_turmas as turma ON aluno_turma.id_turma_fk = turma.id_turma WHERE turma.id_sala_fk = 7;
```

![img](image-51.png)
![img](image-52.png)
![img](image-53.png)
![img](image-54.png)

***
- Liste o nome_curso e a carga_horaria para cursos com carga_horaria maior que 1000 horas.
```sql
SELECT curso.nome_curso, curso.carga_horaria FROM tb_cursos as curso WHERE carga_horaria > 1000;
```

![img](image-55.png)

***
- Encontre a sigla_turma e o turno para as turmas cujo id_curso_fk é 8 (Enfermagem) e que estão alocadas na id_sala_fk 11.
```sql
SELECT turma.sigla_turma, turma.turno FROM tb_turmas as turma WHERE turma.id_curso_fk = 8 AND turma.id_sala_fk = 11;
```

![img](image-56.png)

***
- Liste o nome dos docentes que são especializados em 'Administração'.

```sql
SELECT docente.nome FROM tb_docentes as docente WHERE docente.especializacao = "Administração";
```

![img](image-57.png)

- Liste o id_aluno, nome e data_nascimento para os alunos com id_aluno maior que 230.
```sql
SELECT aluno.id_aluno, aluno.nome, aluno.data_nascimento FROM tb_alunos as aluno WHERE id_aluno > 230;
```

![img](image-58.png)