clear; clc; close all;

A = [ 1,  2, -3; 
     -1,  1,  5; 
      2, -1, -1];

B = [-4; 1; -2];

D = det(A);

A1 = A; A1(:,1) = B;
A2 = A; A2(:,2) = B;
A3 = A; A3(:,3) = B;

x1 = det(A1) / D;
x2 = det(A2) / D;
x3 = det(A3) / D;

fprintf('--- Resultados Sistema 2 ---\n');
fprintf('x1 = %.4f\n', x1);
fprintf('x2 = %.4f\n', x2);
fprintf('x3 = %.4f\n', x3);

[X, Y] = meshgrid(-5:0.5:5);

Z1 = (-4 - X - 2*Y) / -3;

Z2 = (1 + X - Y) / 5;

Z3 = (-2 - 2*X + Y) / -1;

figure('Name', 'Gráfica Sistema 2');
hold on;

surf(X, Y, Z1, 'FaceAlpha', 0.5, 'EdgeColor', 'none', 'DisplayName', 'Ec 1');
surf(X, Y, Z2, 'FaceAlpha', 0.5, 'EdgeColor', 'none', 'DisplayName', 'Ec 2');
surf(X, Y, Z3, 'FaceAlpha', 0.5, 'EdgeColor', 'none', 'DisplayName', 'Ec 3');

plot3(x1, x2, x3, 'ko', 'MarkerSize', 12, 'MarkerFaceColor', 'y', 'DisplayName', 'Solución');

grid on; view(3);
xlabel('x1'); ylabel('x2'); zlabel('x3');
title('Ejercicio 2');
legend show;
colormap autumn;