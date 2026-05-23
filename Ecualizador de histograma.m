% El símbolo de porcentaje sirve para hacer comentarios
% Estas tres líneas son de buena práctica para limpiar el entorno antes de correr el código
clc;        % Limpia la consola
clear;      % Borra las variables viejas del Workspace
close all;  % Cierra cualquier ventana de imagen que haya quedado abierta

% 1. Seleccionar y leer la imagen [cite: 15, 21]
% Usaremos cameraman.tif que ya viene incluida en MATLAB y está en escala de grises [cite: 16]
I = imread('cameraman.tif');

% 2. Exploración inicial [cite: 27]
% Mostrar la imagen en una ventana nueva [cite: 29]
figure(1);
imshow(I); 
title('Imagen Original');
% b) Histograma original (usando la función de MATLAB) 
figure(2); % Abre una segunda ventana para no borrar la imagen
imhist(I);
title('Histograma Original');

% --- 3. CONSTRUCCIÓN PROBABILÍSTICA  ---

% Obtener dimensiones de la matriz y el total de píxeles (N)
[filas, columnas] = size(I);
N = filas * columnas; % Número total de píxeles [cite: 42]

% a) Construir el histograma manualmente (arreglo de 256 posiciones) 
h = zeros(256, 1);
for i = 1:filas
    for j = 1:columnas
        % Leemos la intensidad (0-255)
        intensidad = I(i, j);

        % Sumamos 1 al contador (se suma 1 al índice porque Matlab empieza en 1)
        h(intensidad + 1) = h(intensidad + 1) + 1;
    end
end

% b) Calcular la Función de Probabilidad: f(x) = h(x)/N [cite: 38, 39]
f = h / N; 

% c) Calcular la Función Acumulada: F(x) = suma de f(i) [cite: 43, 46]
% La construiremos manualmente sumando la probabilidad anterior
F = zeros(256, 1);
acumulado = 0;

for i = 1:256
    acumulado = acumulado + f(i);
    F(i) = acumulado;
end

% --- 4. FUNCIÓN DE TRANSFORMACIÓN ---
L = 256; % Total de niveles de intensidad

% Calcular el vector de transformación 's'. 
% Usamos 'round' para redondear a valores enteros de píxeles (0-255).
s = round((L - 1) * F); 

% Gráfica del mapeo: niveles de intensidad (x) vs intensidad nueva (y)
figure(3);
plot(0:255, s, 'LineWidth', 2, 'Color', 'b');
title('Mapeo de Transformación');
xlabel('Intensidad original (r)');
ylabel('Intensidad nueva (s)');
grid on;

% --- 5. APLICAR EL MAPEO A LA IMAGEN Y MOSTRAR RESULTADOS ---

% Crear matriz vacía para la nueva imagen del mismo tamaño y tipo
I_ecualizada = zeros(filas, columnas, 'uint8');

% Aplicar el mapeo píxel por píxel
for i = 1:filas
    for j = 1:columnas
        intensidad_original = I(i, j);
        % Asignar el nuevo valor usando el vector 's' (sumando 1 al índice)
        I_ecualizada(i, j) = s(intensidad_original + 1);
    end
end

% Mostrar los resultados finales en una ventana dividida
figure(4);

% Imagen original
subplot(2, 2, 1);
imshow(I);
title('Imagen Original');

% Imagen ecualizada
subplot(2, 2, 2);
imshow(I_ecualizada);
title('Imagen Ecualizada');

% Histograma original (usando la función de MATLAB para rápida visualización)
subplot(2, 2, 3);
imhist(I);
title('Histograma Original');

% Histograma ecualizado
subplot(2, 2, 4);
imhist(I_ecualizada);
title('Histograma Ecualizado');