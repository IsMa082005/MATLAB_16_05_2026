clear; clc; close all;

A = [5, 3, 1; -2, -1, 2; 1, -2, -1];
B = [4; 6; -8];

D = det(A);
A1 = A; A1(:,1) = B;
A2 = A; A2(:,2) = B;
A3 = A; A3(:,3) = B;

x1 = det(A1) / D;
x2 = det(A2) / D;
x3 = det(A3) / D;

fprintf('Resultados:\n x1 = %.2f, x2 = %.2f, x3 = %.2f\n', x1, x2, x3);

[X1, X2] = meshgrid(-10:0.5:10);

Z1 = (4 - 5*X1 - 3*X2) / 1;

Z2 = (6 + 2*X1 + X2) / 2;

Z3 = (-8 - X1 + 2*X2) / -1;

figure('Name', 'Repaso de Parcial - Gráfica de Planos');
hold on;

surf(X1, X2, Z1, 'FaceAlpha', 0.4, 'EdgeColor', 'none', 'DisplayName', 'Ecuación 1');
surf(X1, X2, Z2, 'FaceAlpha', 0.4, 'EdgeColor', 'none', 'DisplayName', 'Ecuación 2');
surf(X1, X2, Z3, 'FaceAlpha', 0.4, 'EdgeColor', 'none', 'DisplayName', 'Ecuación 3');

plot3(x1, x2, x3, 'ro', 'MarkerSize', 12, 'MarkerFaceColor', 'r', 'DisplayName', 'Solución');

grid on; view(3);
xlabel('Eje X1'); ylabel('Eje X2'); zlabel('Eje X3');
title('(Método Determinantes)');
legend show;
colormap winter; 