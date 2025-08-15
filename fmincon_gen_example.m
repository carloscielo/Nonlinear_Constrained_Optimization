clc

%%ELI5
%fmincon has a few arguments and parameters discussed below the function
%handle can be written as follows 
%
%[X,FVAL,EXITFLAG,OUTPUT,LAMBDA,GRAD,HESSIAN] = 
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

%the following function tests our non linear constraints
[c,ceq] = nonlcon(x0)


function [c, ceq] = nonlcon(x)
c = 25.0 - x(1)*x(2)*x(3)*x(4);
ceq = sum(x.^2)-40;
end

%the following objective function tests...
objective = @(x) x(1)*x(4)*(x(1)+x(2)+x(3))+x(3);


lb = 1.0*ones(4);
ub = 5.0*ones(4);

disp(['initial objective:' num2str(objective(x0))])



