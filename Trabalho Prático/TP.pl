/*Trabalho Prático - Lógica para computação.
Alunos:
    Amanda Steglich de Oliveira
    Francesco da Rocha Lui
    Isadora Ivaniski Nicoli
    Luane Piloneto Dal Mora 
*/

/* ================= PARTE 1: FATOS ================= */

% professor(Nome, Departamento, Titulacao)
professor(anderson, eco, doutor).
professor(soraia, cc, doutor).
professor(isabel, matematica, mestre).
professor(henry, cc, doutor).
professor(agustini, cc, doutor).
professor(otavio, cdia, mestre).

% estudante(Nome, Curso, AnoIngresso)
estudante(amanda, cc, 2026/1).
estudante(isadora, cc, 2026/1).
estudante(catatau, ee, 2022/2).
estudante(francesco, eco, 2026/1).
estudante(luane, cdia, 2026/1).
estudante(miguel, cc, 2026/1).

% cursa(Estudante, Disciplina, Semestre)
cursa(isadora, logica, segundo).
cursa(isadora, poo, segundo).
cursa(amanda, logica, segundo).
cursa(amanda, alest_i, segundo).
cursa(catatau, circuitos_i, terceiro).
cursa(francesco, poo_eco, segundo).
cursa(francesco, fsd, segundo).
cursa(luane, pod, segundo).
cursa(luane, calc_ii, segundo).
cursa(luane, logica, segundo). 
cursa(miguel, fsd, terceiro).

% orienta(Professor, Estudante)
orienta(agustini, isadora).
orienta(anderson, francesco).
orienta(henry, catatau).
orienta(isabel, luane).
orienta(soraia, amanda).
orienta(anderson, henry).

% O uso de letras minúsculas ex: miguel, alest_i, ..., indica que aquilo é um átomo, um valor fixo.
% O ponto final (.) funciona como o ponto final de uma frase, ele termina uma cláusula.

/* ================= PARTE 2: RELAÇÕES DERIVADAS =================
Implemente as seguintes regras utilizando recursao e corte (!) quando necessario para
evitar loops infinitos:

colega_turma(X, Y): Dois estudantes X e Y sao colegas se cursaram pelo menos
uma disciplina no mesmo semestre (com X != Y ). */

/*Em leitura seria algo como: é colega de turma se X é estudante e Y é estudante, e X é diferente de Y e da disciplina que
X cursa, verifique se Y também tem*/
% colega_turma(X, Y)

colega_turma(X, Y) :-
    estudante(X, _, _),
    estudante(Y, _, _),
    dif(X, Y),
    cursa(X, D, S),
    cursa(Y, D, S).

% O sinal (:-) significa que "a" é verdade SE "b" for verdade.
% O underline (_) funciona como um dont care, ele não se importa com o valor que tem ali.
% A vírgula (,) é a nossa conjunção E (^), ou seja, todas as condições precisam ser verdadeiras.

/*ancestral_academico(Professor, Estudante): Define a arvore academica de orientacao. Um professor e ancestral academico
de um estudante se ele o orientou diretamente ou se orientou alguem que e ancestral academico desse estudante.*/
/*A lógica seria: Prof é ancestral acadêmico de um estudante se ele orientar estudante diretamente, ou se orienta X que orienta o estudante.*/
% ancestral_academico(Professor, Estudante)

% Caso 1: orientação direta.
ancestral_academico(P, E) :-
    orienta(P, E).

% Caso 2: orientação indireta.
ancestral_academico(P, E) :-
    orienta(P, X),
    ancestral_academico(X, E).
  

/*rede_colaboracao(X, Y, Grau): Determina a distancia academica minima (Grau)
entre duas pessoas (estudantes ou professores). Considere que ha uma conexao
direta se houver relacao de orientacao ou se forem colegas de turma.*/
% rede_colaboracao(X, Y, Grau)

% Verifica se duas pessoas possuem conexão.
conexao(X, Y) :-
    orienta(X, Y).
conexao(X, Y) :-
    orienta(Y, X).
conexao(X, Y) :-
    colega_turma(X, Y).

% Busca o menor grau de colaboração.
rede_colaboracao(X, Y, Grau) :-
    X \= Y,
    busca_grau(X, Y, 1, Grau).

% Retorna o grau se encontrar um caminho.
busca_grau(X, Y, GrauAtual, Grau) :-
    caminho(X, Y, GrauAtual),
    !,
    Grau = GrauAtual.

% Se não encontrar, aumenta o grau e tenta novamente.
busca_grau(X, Y, GrauAtual, Grau) :-
    GrauAtual < 20,
    NovoGrau is GrauAtual + 1,
    busca_grau(X, Y, NovoGrau, Grau).

% Verifica se existe conexão direta.
caminho(X, Y, 1) :-
    conexao(X, Y).

% Procura conexões indiretas.
caminho(X, Y, Grau) :-
    Grau > 1,
    conexao(X, Z),
    NovoGrau is Grau - 1,
    caminho(Z, Y, NovoGrau).

% "is" faz conta aritmética.

/* ================= PARTE 3: CONSULTAS AVANÇADAS =================
Escreva regras para consultas complexas que respondam as seguintes perguntas (e inclua
os exemplos de consultas no codigo):
academico_isolado(P): Identifica professores que nao possuem nenhum orientando
direto nem indireto. */
% academico_isolado(P)
academico_isolado(P) :-
    professor(P, _, _),             % Verifica se P esta cadastrado como professor
    \+ ancestral_academico(P, _).   % Verifica se P nao possui orientandos

/*conflito_horario(E1, E2, D): Verifica se dois estudantes E1 e E2 cursam a mesma
disciplina D no mesmo semestre, mas possuem orientadores de departamentos diferentes*/
% conflito_horario(E1, E2, D)
conflito_horario(E1, E2, D) :-
    dif(E1, E2),                    % Garante que os estudantes sejam diferentes
    cursa(E1, D, S),                % Verifica a disciplina e o semestre cursado por E1
    cursa(E2, D, S),                % Verifica se E2 cursa a mesma disciplina no mesmo semestre
    orienta(P1, E1),                % Identifica o orientador de E1
    orienta(P2, E2),                % Identifica o orientador de E2
    professor(P1, Dep1, _),         % Identifica o departamento do orientador de E1
    professor(P2, Dep2, _),         % Identifica o departamento do orientador de E2
    dif(Dep1, Dep2).                % Verifica se os orientadores pertencem a departamentos diferentes

    % A letra maiúscula, ex: X, Y, Dep1, ..., significa uma variável, ele tenta achar valores que tornem essa regra verdadeira.
    % dif(X,Y) ou \= representa que X é diferente de Y.

/* ================= PARTE 4: ALOCAÇÃO COM RESTRIÇÕES =================
Implemente o predicado formar_banca(Estudante, Professor1, Professor2) que seleciona dois professores distintos para a banca de um estudante,
obedecendo as seguintes restricoes logicas:
Nenhum dos professores pode ser o orientador direto do estudante.
Pelo menos um dos professores da banca deve pertencer ao mesmo departamento
do curso do estudante.
Os dois professores nao podem ter uma relacao direta de orientacao entre si.*/
% formar_banca(E1, P1, P2)
formar_banca(E, P1, P2) :-
    estudante(E, Curso, _),
    professor(P1, Dep1, _),
    professor(P2, Dep2, _),
    dif(P1, P2),                         
    \+ orienta(P1, E),                   
    \+ orienta(P2, E),
    mesmo_depto(Curso, Dep1, Dep2),      
    \+ orienta(P1, P2),                  
    \+ orienta(P2, P1).

% Verdadeiro se ao menos um dos departamentos for o do curso
mesmo_depto(Curso, Dep1, _) :-
    Curso == Dep1, !.
mesmo_depto(Curso, _, Dep2) :-
    Curso == Dep2.

% \+ significa negação por falha. Se ele não consegue provar, significa que é falso.
% O sinal de exclamação (!) é o "corte", ele diz ao prolog que se ele ja achou uma solução, não precisa procurar outra alternativa.

/********************************************************
TESTES DE CONSULTAS

PARTE 2:
 colega_turma(isadora, amanda).
 colega_turma(francesco, miguel).
 colega_turma(luane, catatau).

 ancestral_academico(anderson, francesco).
 ancestral_academico(isabel, luane).
 ancestral_academico(henry, luane).

 rede_colaboracao(francesco, anderson, G).
 rede_colaboracao(soraia, agustini, G).
 rede_colaboracao(luane, amanda, G).

PARTE 3:
 academico_isolado(otavio).
 academico_isolado(soraia).
 academico_isolado(agustini).
 academico_isolado(P).

 conflito_horario(luane, amanda, logica).
 conflito_horario(isadora, amanda, logica).
 conflito_horario(E1, E2, D).

PARTE 4:
 formar_banca(luane, henry, otavio).
 formar_banca(isadora, isabel, soraia).
 formar_banca(francesco, anderson, agustini).
 formar_banca(catatau, P1, P2).
 formar_banca(isadora, P1, P2).
********************************************************/
