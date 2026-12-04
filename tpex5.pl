somme_liste([], 0).

somme_liste([T|Q], S) :-
    somme_liste(Q, S1),
    S is T + S1.