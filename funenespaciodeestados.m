M = .5;
m = 0.2;
b = 0.1;
I = 0.006;
g = 9.8;
l = 0.3;

p = I*(M+m)+M*m*l^2; %Denominadores paras las  matrices A and B 

A = [0      1              0           0;
     0 -(I+m*l^2)*b/p  (m^2*g*l^2)/p   0;
     0      0              0           1;
     0 -(m*l*b)/p       m*g*l*(M+m)/p  0];
B = [     0;
     (I+m*l^2)/p;
          0;
        m*l/p];
C = [1 0 0 0;
     0 0 1 0];
D = [0;
     0];

estados = {'x' 'x_dot' 'phi' 'phi_dot'};
entradas = {'u'};
salidas = {'x'; 'phi'};

sys_ss = ss(A,B,C,D,'statename',estados,'inputname',entradas,'outputname',salidas)

sys_tf = minreal(tf(sys_ss))