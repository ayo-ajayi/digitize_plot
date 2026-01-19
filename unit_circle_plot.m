clear; close all; clc;
S = load("./unit_circle_data.mat");
disp('Variables extracted:'), disp(fieldnames(S)')

x=S.xData(:);
y=S.yData(:);

% --- Least-squares circle fit: x^2 + y^2 + A x + B y + C = 0 ---
M = [x, y, ones(size(x))];
rhs = -(x.^2 + y.^2);
p = M \ rhs;                 % [A; B; C]

xc = -p(1)/2;
yc = -p(2)/2;
r  = sqrt(xc^2 + yc^2 - p(3));

fprintf('Fitted center: (%.6f, %.6f)\n', xc, yc);
fprintf('Fitted radius: %.6f\n', r);

t = linspace(0, 2*pi, 600);
xf = xc + r*cos(t);
yf = yc + r*sin(t);

figure('Color','w'); hold on; grid on; axis equal;
plot(x, y, 'ro', 'MarkerSize', 6, 'LineWidth', 1.5);
plot(xf, yf, 'b-', 'LineWidth', 2);
plot(xc, yc, 'kx', 'MarkerSize', 12, 'LineWidth', 2);
legend('Digitized points','Fitted circle','Center','Location','best');
xlabel('x'); ylabel('y');
title('Circle fit from digitized points');

dist = sqrt((x-xc).^2 + (y-yc).^2);
res  = dist - r;
fprintf('Residual std (radius error): %.3e\n', std(res));

