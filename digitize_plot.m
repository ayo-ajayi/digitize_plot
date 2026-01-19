function [xData, yData] = digitize_plot(imgPath, outCsv)
% DIGITIZE_PLOT  Extract (x,y) data from a plot image.
%
% Usage:
%   [x,y] = digitize_plot_from_image("figure.png", "extracted.csv");
%
% Notes:
% - Supports linear or log axes (you choose).
% - You manually click calibration points and curve points.

    if nargin < 1 || isempty(imgPath)
        [f,p] = uigetfile({'*.png;*.jpg;*.jpeg;*.tif;*.tiff;*.bmp','Image files'}, 'Select plot image');
        if isequal(f,0), error('No image selected.'); end
        imgPath = fullfile(p,f);
    end
    if nargin < 2 || isempty(outCsv)
        outCsv = "extracted_data.csv";
    end

    I = imread(imgPath);

    figure('Name','Plot Digitizer (MATLAB)','Color','w');
    imshow(I); axis image; hold on;
    title({
        'Step 1: Calibrate axes'
        'You will click 2 points on x-axis and 2 points on y-axis.'
        });


    axTypeX = menu('X-axis scale?', 'Linear', 'Log10');
    axTypeY = menu('Y-axis scale?', 'Linear', 'Log10');
    isLogX = (axTypeX == 2);
    isLogY = (axTypeY == 2);

    % --- Calibration: X axis ---
    disp('Click TWO points on the x-axis (tick marks).');
    [px, py] = ginput(2);
    plot(px, py, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5);

    x1 = input('Enter the real x-value for point #1: ');
    x2 = input('Enter the real x-value for point #2: ');

    if isLogX
        if x1 <= 0 || x2 <= 0, error('Log axis requires positive x values.'); end
        X1 = log10(x1); X2 = log10(x2);
    else
        X1 = x1; X2 = x2;
    end


    aX = (X2 - X1) / (px(2) - px(1));
    bX = X1 - aX * px(1);

    % --- Calibration: Y axis ---
    disp('Click TWO points on the y-axis (tick marks).');
    [qx, qy] = ginput(2);
    plot(qx, qy, 'go', 'MarkerSize', 8, 'LineWidth', 1.5);

    y1 = input('Enter the real y-value for point #1: ');
    y2 = input('Enter the real y-value for point #2: ');

    if isLogY
        if y1 <= 0 || y2 <= 0, error('Log axis requires positive y values.'); end
        Y1 = log10(y1); Y2 = log10(y2);
    else
        Y1 = y1; Y2 = y2;
    end

    aY = (Y2 - Y1) / (qy(2) - qy(1));
    bY = Y1 - aY * qy(1);

    % --- Digitize curve ---
    title({
        'Step 2: Digitize curve'
        'Click points along the curve. Press ENTER when finished.'
        });
    disp('Now click points along the curve. Press ENTER when done.');
    [cx, cy] = ginput();
    plot(cx, cy, 'b.-', 'LineWidth', 1.2, 'MarkerSize', 10);


    X = aX * cx + bX;
    Y = aY * cy + bY;

    if isLogX, xData = 10.^X; else, xData = X; end
    if isLogY, yData = 10.^Y; else, yData = Y; end


    [xData, idx] = sort(xData);
    yData = yData(idx);


    T = table(xData(:), yData(:), 'VariableNames', {'x','y'});
    writetable(T, outCsv);
    save(strrep(outCsv, '.csv', '.mat'), 'xData', 'yData', 'imgPath', 'isLogX', 'isLogY');

    disp("Saved: " + outCsv);
    disp("Saved: " + strrep(outCsv, '.csv', '.mat'));


    figure('Color','w');
    plot(xData, yData, 'o-');
    grid on;
    xlabel('x'); ylabel('y');
    title('Extracted Data (Digitized)');
end
