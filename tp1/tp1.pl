homme(ali).
homme(jamal).
homme(bilal).
homme(bassim).
homme(driss).
homme(bil).

femme(jamila).
femme(chaimae).
femme(assia).
femme(malika).
femme(sanae).

pere(ali, jamal).
pere(jamal, bilal).
pere(bilal, bassim).
pere(bilal, assia).
pere(jamal, assia).
pere(ilyes, bil).

mere(jamila, jamal).
mere(chaimae, assia).
mere(chaimae, bilal).
mere(assia, bil).
mere(malika, bassim).
mere(malika, sanae).

parent(X, Y) :-
	pere(X, Y).
parent(X, Y) :-
	mere(X, Y).
fils(X, Y) :-
	homme(X),
	parent(Y, X).
fille(X, Y) :-
	femme(X),
	parent(Y, X).
grand_pere(X, Y) :-
	homme(X),
	pere(X, Z),
	parent(Z, Y).
grand_mere(X, Y) :-
	femme(X),
	mere(X, Z),
	parent(Z, Y).
frere(X, Y) :-
	homme(X),
	parent(A, X),
	parent(A, Y),
	X \== Y.
soeur(X, Y) :-
	femme(X),
	parent(A, X),
	parent(A, Y),
	X \== Y.
aime(malika, jus).
aime(bil, X) :-
	aime(X, jus).

savant(bilal).

boit(X, Y) :-
	savant(X),
	aime(X, Y).

enfant(X,Y):- pere(Y,X).
enfant(X,Y):- mere(Y,X).

--exercice5 List

longueur([], 0).
longueur([_, | Q], N) :-
	longueur(Q , Nq),
	N is Nq + 1.