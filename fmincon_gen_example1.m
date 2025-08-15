clc

%%ELI5
%fmincon has a few arguments and parameters discussed below the function
%handle can be written as follows 
%
%[X,FEVAL,EXITFLAG,OUTPUT,LAMBDA,GRAD,HESSIAN] = 
%fmincon(FUN, X0, A, B, Aeq, Beq, LB, UB, NONLCON, OPTIONS)
%
%FUN = objective function which it is the goal to minimize
% 
% X0 = initial guesses
% 
% A,B = inequality constraints, linear matrices or vectors. 
% 
% Aeq,Beq = equality constraints, linear
% 
% LB,UB = lower and upper bound on X
% 
% NONLCON = non linear constraints, usually an equality
% 
% OPTIONS - final parameters to the function
%
%The following is a extremely generic example of running fmincon. 


%X(0)
x0 = [1,5,5,1];

%NonLinear Constraints,
nlcon = @nonlcon;

%Objective function to minimize,
objective = @(x) x(1)*x(4)*(x(1)+x(2)+x(3))+x(3);
disp(['initial objective:' num2str(objective(x0))])

%Upper and lower bounts
lb = 1.0*ones(4);
ub = 5.0*ones(4);

%linear constraints, we dont have any
A = [];
B = [];
Aeq = [];
Beq = [];

[x,feval,exitflag,output] = fmincon(objective,x0,A, B, Aeq, Beq, lb, ub, nlcon)
disp(['final objective: ' num2str(objective(x))])

function [c, ceq] = nonlcon(x)
c = 25.0 - x(1)*x(2)*x(3)*x(4);
ceq = sum(x.^2)-40;
end

