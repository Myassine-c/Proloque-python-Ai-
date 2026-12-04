somme_liste([], 0).

somme_liste([T|Q], S) :-
    somme_liste(Q, S1),
    S is T + S1.

membre(X,[X | _]).
membre(X, [_ | Q]):- membre(X, Q).

que_des_zero([]).

que_des_zero([0 | Q]):- que_des_zero(Q).

tous_egaux(X , [X]).
tous_egaux(X,[X|Q]):- tous_egaux(X,Q).

tous_positifs([]).
tous_positifs([T | Q]):- T > 0, tous_positifs(Q).

longueur([], 0).
longueur([_|T] , N):- longueur(T, N1), N is N1 + 1.

indice(X,[X |_], 1).
indice(X,[Y | Q] , N):- X \== Y, indice(X, Q, N1), N is N1 + 1.

concat([], L2, L2).
concat([X | L1], L2, [X | L3]):- concat(L1, L2, L3).

range_pairs([],[]).
range_pairs([_],[]).
range_pairs([_, Y|L], [Y|R]):- range_pairs(L,R).

remplace(_, _, [],[]).
remplace(X , Y, [X | L1], [Y|L2]):- remplace(X,Y,L1,L2).
remplace(X, Y, [Z | L1], [Z | L2]):- Z \== X, remplace(X,Y,L1,L2).


partage([], _, [], []).
partage([Y | L], X, [Y | L1], L2) :- Y < X, partage(L, X, L1, L2).
partage([Y | L], X, L1, [Y | L2]):- Y >= X, partage(L,X,L1,L2).