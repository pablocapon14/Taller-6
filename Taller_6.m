%% Figura 1.1 - Respuesta al escalón con diferentes valores de zeta
clc; clear; close all;

wn = 2; % frecuencia natural
zetas = [0 0.2 0.4 0.6 0.8 1.0 1.2 2.0]; % diferentes factores de amortiguamiento
colors = lines(length(zetas));

figure;
hold on;
for i = 1:length(zetas)
    Gs = tf(wn^2, [1 2*zetas(i)*wn wn^2]);
    [y,t] = step(Gs,0:0.01:15);
    plot(t,y,'Color',colors(i,:),'DisplayName',['\zeta = ', num2str(zetas(i))]);
end
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Figura 1.1: Respuesta de sistemas de segundo orden con diferentes valores de \zeta');
legend show;
grid on;

%% Figura 1.2 - Cuatro respuestas clásicas de segundo orden
zetas_fig2 = [0 0.4 1 2]; % no amortiguado, subamortiguado, crítico, sobreamortiguado
titles = {'(a) No amortiguado','(b) Subamortiguado','(c) Críticamente amortiguado','(d) Sobreamortiguado'};

figure;
for i = 1:4
    Gs = tf(wn^2, [1 2*zetas_fig2(i)*wn wn^2]);
    
    % Respuesta al escalón
    subplot(4,2,2*i-1);
    step(Gs,0:0.01:15);
    title(['Respuesta al escalón ', titles{i}]);
    grid on;
    
    % Diagrama de polos y ceros
    subplot(4,2,2*i);
    pzmap(Gs);
    title(['Polos y ceros ', titles{i}]);
    grid on;
end

