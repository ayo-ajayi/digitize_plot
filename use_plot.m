clear; close all; clc;
S = load("./extracted_data.mat");
disp('Variables in extracted_data.mat:'), disp(fieldnames(S)')

xData = S.xData;
yData=S.yData;

plot(xData, yData, 'o-')
grid on
xlabel('x')
ylabel('y')

