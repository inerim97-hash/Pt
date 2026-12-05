M = 0.5;
m = 0.2;
b = 0.1;
I = 0.006;
g = 9.8;
l = 0.3;

q = (M+m)*(I+m*l^2)-(m*l)^2;
s = tf('s');

P_cart = (((I+m*l^2)/q)*s^2 - (m*g*l/q))/(s^4 + (b*(I + m*l^2))*s^3/q - ((M + m)*m*g*l)*s^2/q - b*m*g*l*s/q);
P_pend = (m*l*s/q)/(s^3 + (b*(I + m*l^2))*s^2/q - ((M + m)*m*g*l)*s/q - b*m*g*l*s/q);

% 1. Concatenar las salidas
sys_tf = [P_cart ; P_pend];

% 2. Normalizar el polinomio dividiendo entre el coeficiente de s^4
sys_tf = minreal(sys_tf);

% 3. Asignar nombres a entradas y salidas
sys_tf.InputName = {'u'};
sys_tf.OutputName = {'x'; 'phi'};

% Mostrar resultado
sys_tf