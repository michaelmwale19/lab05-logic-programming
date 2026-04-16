% Lab 5 Task 1: Family Tree
% Define facts for a family and implement relationship rules.

% Facts: parent(Parent, Child)
parent(daniel, anna).
parent(daniel, justin).
parent(anna, debra).
parent(anna, jeffrey).
parent(david, john).

% Facts: male/female
male(daniel).
male(justin).
male(jeffrey).
male(david).
male(john).
female(anna).
female(debra).

% YOUR TASK: Implement these rules

% father(X, Y) - X is father of Y
father(X, Y) :- male(X), parent(X, Y).

% mother(X, Y) - X is mother of Y
mother(X, Y) :- female(X), parent(X, Y).

% grandparent(X, Y) - X is grandparent of Y
grandparent(X, Y) :-parent(X, Z), parent(Z, Y). 

% sibling(X, Y) - X and Y are siblings (same parent, different people)
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% ancestor(X, Y) - X is ancestor of Y (recursive!)
ancestor(X, Y) :- parent(X, Y). 
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% Test queries:
% ?- father(daniel, anna).  % true
% ?- grandparent(daniel, debra).  % true
% ?- sibling(anna, justin).  % true
% ?- ancestor(daniel, john).  % true
