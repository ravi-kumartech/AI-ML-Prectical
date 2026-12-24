% Facts: student(Name). enrolled(Student, Course).
student(ravi).
student(priya).
student(aman).
enrolled(ravi, ai).
enrolled(priya, ai).
enrolled(aman, dbms).

% Rule: two different students in the same course
classmates(X, Y) :- enrolled(X, C), enrolled(Y, C), X \= Y.

% ?- enrolled(Who, ai).
% ?- classmates(ravi, Who).
# output

%?- enrolled(Who, ai).
%Who = ravi
%Who = priya
%?- classmates(ravi, Who).
%Who = priya