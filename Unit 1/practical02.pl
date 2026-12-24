arithmetic(A, B) :-
    S is A + B, D is A - B, P is A * B, Q is A / B,
    write(sum=S), nl, write(diff=D), nl,
    write(product=P), nl, write(quotient=Q), nl.

factorial(0, 1).
factorial(N, F) :- N > 0, M is N - 1, factorial(M, G), F is N * G.

fib(0, 0).
fib(1, 1).
fib(N, F) :- N > 1, A is N - 1, B is N - 2,
    fib(A, X), fib(B, Y), F is X + Y.

series(N) :- Last is N - 1, between(0, Last, I), fib(I, F),
    write(F), write(' '), fail.
series(_) :- nl.

% ?- arithmetic(10, 2).
% ?- factorial(5, F).
% ?- series(8).