matriz = [1 2 1 ; -3 2 -5 ; 2 6 -1];
dp = det(matriz);

matrizx = [0 2 1 ; 2 2 -5 ; -2 6 -1];
dx = det(matrizx);

matrizy = [1 0 1 ; -3 2 -5 ; 2 -2 -1];
dy = det(matrizy)

matrizz = [1 2 0 ; -3 2 2 ; 2 6 -2];
dz = det(matrizz)

x = dx / dp
y = dy / dp
z = dz / dp