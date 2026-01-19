clear; close all; clc;

S = load("./sine_curve_data.mat");
disp('Variables extracted:'), disp(fieldnames(S)')

x = S.xData(:);
y = S.yData(:);

figure('Color','w');
plot(x, y, 'b-', 'MarkerSize', 6, 'LineWidth', 1.2);
grid on; axis tight;
xlabel('x'); ylabel('y');