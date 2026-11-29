% Separacion de seis audios mezclados con ICA (FastICA).
% Procesos Estocasticos (86.09), FIUBA, 2do cuatrimestre 2022.
% Version final del trabajo: transcripta del apendice del informe (docs/report-es.pdf).
%
% Requiere el paquete FastICA en el path de MATLAB:
%   https://research.ics.aalto.fi/ica/fastica/
% y seis archivos .wav de al menos 6 s a 44,1 kHz (no se incluyen en el repo).

addpath 'FastICA_25';
close all;
clc;

% Audios originales
files = {'fox.wav',
         'micky.wav',
         'lead.wav',
         'synth.wav',
         'guitarra.wav',
         'mundial.wav'};

% Recorte de los audios a 6 segundos: 264600 muestras
S = zeros(6,264600);
for i = 1:6
    [test,Fs] = audioread(files{i});
    y = test(1:264600,1);
    S(i,:) = y;
end

% Matriz de mezcla
A = zeros(6,6);
for i = 1:6
    for j = 1:6
        A(i,j) = random('Uniform', 0.1, 10000);
    end
end

% Mezcla
X = zeros(6,264600);
for i = 1:6
    for j = 1:6
        X(i,:) = X(i,:) + A(i,j) * S(j,:);
    end
end

% ICA
estimaciones = fastica(X);

%***********************
% Verificacion graficos
%***********************

% Visualizar los audios originales y las mezclas
figure
for i = 1:6
    subplot(2,6,i)
    plot(S(i,:))
    title(['Audio ',num2str(i)])
    xlabel('n')
    ylabel(['s',num2str(i)])
    subplot(2,6,i+6)
    plot(X(i,:))
    title(['Mezcla ',num2str(i)])
    xlabel('n')
    ylabel(['x',num2str(i)])
end

% Visualizar los audios originales y las estimaciones
figure
for i = 1:6
    subplot(2,6,i)
    plot(S(i,:))
    title(['Audio ',num2str(i)])
    xlabel('n')
    ylabel(['s',num2str(i)])
    subplot(2,6,i+6)
    plot(estimaciones(i,:))
    title(['Estimacion ',num2str(i)])
    xlabel('n')
    ylabel(['~s',num2str(i)])
end

%***********************
% Verificacion audios
%***********************

% Audios originales
for i = 1:6
    disp(i);
    sound(S(i,:),Fs);
    pause;
end

% Mezclas
for i = 1:6
    disp(i);
    sound(X(i,:),Fs);
    pause;
end

% Estimaciones
for i = 1:6
    disp(i);
    sound(estimaciones(i,:),Fs);
    pause;
end
