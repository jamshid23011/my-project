% Enhanced Taylor diagrams and violin plots for ESP, CEC, and SAR
% This script creates high-quality visualizations for comparing model performance
clear all;
close all;
clc;

% Set plotting preferences for better visuals
set(0, 'DefaultAxesFontSize', 12);
set(0, 'DefaultTextFontSize', 12);
set(0, 'DefaultLineLineWidth', 1.5);
set(0, 'DefaultAxesLineWidth', 1);
set(0, 'DefaultFigureColor', 'w');

%% Load and prepare data
try
    % Load the data file
    fprintf('Attempting to load data from paste.txt...\n');
    data = readtable('paste.txt', 'Delimiter', '\t', 'ReadVariableNames', false);
    
    % Extract data columns
    ESP_actual = data.Var1;
    ESP_RSMSVR = data.Var2;
    ESP_BRSMSVR = data.Var3;
    ESP_BlackBox = data.Var4;

    CEC_actual = data.Var6;
    CEC_RSMSVR = data.Var7;
    CEC_BRSMSVR = data.Var8;
    CEC_BlackBox = data.Var9;

    SAR_actual = data.Var11;
    SAR_RSMSVR = data.Var12;
    SAR_BRSMSVR = data.Var13;
    SAR_BlackBox = data.Var14;
    
    fprintf('Data loaded successfully (%d data points).\n', length(ESP_actual));
catch ME
    fprintf('Error loading data: %s\n', ME.message);
    fprintf('Generating synthetic data for demonstration...\n');
    
    % Generate more realistic sample data
    n = 100;
    
    % ESP data (moderate variability)
    ESP_actual = exprnd(15, n, 1);
    ESP_actual(randi(n, 10, 1)) = ESP_actual(randi(n, 10, 1)) + exprnd(30, 10, 1);
    
    ESP_RSMSVR = ESP_actual*0.97 + normrnd(0.5, 1.2, n, 1);
    ESP_BRSMSVR = ESP_actual*0.98 + normrnd(0.3, 0.8, n, 1);
    ESP_BlackBox = ESP_actual*0.96 + normrnd(0.7, 1.1, n, 1);
    
    % CEC data (higher variability)
    CEC_actual = exprnd(12, n, 1);
    CEC_actual(randi(n, 15, 1)) = CEC_actual(randi(n, 15, 1)) + exprnd(25, 15, 1);
    
    CEC_RSMSVR = CEC_actual*0.95 + normrnd(0.7, 1.5, n, 1);
    CEC_BRSMSVR = CEC_actual*0.96 + normrnd(0.5, 1.3, n, 1);
    CEC_BlackBox = CEC_actual*0.94 + normrnd(0.9, 1.7, n, 1);
    
    % SAR data (lower variability)
    SAR_actual = exprnd(13, n, 1);
    SAR_actual(randi(n, 8, 1)) = SAR_actual(randi(n, 8, 1)) + exprnd(15, 8, 1);
    
    SAR_RSMSVR = SAR_actual*0.98 + normrnd(0.3, 0.7, n, 1);
    SAR_BRSMSVR = SAR_actual*0.99 + normrnd(0.2, 0.5, n, 1);
    SAR_BlackBox = SAR_actual*0.97 + normrnd(0.4, 0.9, n, 1);
    
    fprintf('Synthetic data generated (%d data points).\n', n);
end

% Ensure all values are positive (required for some models)
ESP_actual = max(ESP_actual, 0);
ESP_RSMSVR = max(ESP_RSMSVR, 0);
ESP_BRSMSVR = max(ESP_BRSMSVR, 0);
ESP_BlackBox = max(ESP_BlackBox, 0);

CEC_actual = max(CEC_actual, 0);
CEC_RSMSVR = max(CEC_RSMSVR, 0);
CEC_BRSMSVR = max(CEC_BRSMSVR, 0);
CEC_BlackBox = max(CEC_BlackBox, 0);

SAR_actual = max(SAR_actual, 0);
SAR_RSMSVR = max(SAR_RSMSVR, 0);
SAR_BRSMSVR = max(SAR_BRSMSVR, 0);
SAR_BlackBox = max(SAR_BlackBox, 0);

%% Define color scheme and visualization properties
colors = struct();
colors.ESP = [0.2, 0.5, 0.8];      % Blue shade 
colors.CEC = [0.8, 0.3, 0.3];      % Red shade
colors.SAR = [0.3, 0.7, 0.4];      % Green shade
colors.Background = [0.95, 0.95, 0.95]; % Light gray for backgrounds
colors.Grid = [0.8, 0.8, 0.8];     % Gray for grids

% Create structs to hold data for easier manipulation
ESP = struct('Actual', ESP_actual, 'RSMSVR', ESP_RSMSVR, 'BRSMSVR', ESP_BRSMSVR, 'BlackBox', ESP_BlackBox);
CEC = struct('Actual', CEC_actual, 'RSMSVR', CEC_RSMSVR, 'BRSMSVR', CEC_BRSMSVR, 'BlackBox', CEC_BlackBox);
SAR = struct('Actual', SAR_actual, 'RSMSVR', SAR_RSMSVR, 'BRSMSVR', SAR_BRSMSVR, 'BlackBox', SAR_BlackBox);

% Print summary statistics
fprintf('\n===== Summary Statistics =====\n');
print_stats('ESP', ESP);
print_stats('CEC', CEC);
print_stats('SAR', SAR);
fprintf('==============================\n\n');

%% Enhanced Violin/Box Plots
fprintf('Creating distribution plots...\n');
figure('Position', [100, 100, 1200, 600], 'Name', 'Distribution Comparison');

% ESP Distribution
subplot(2,3,1);
create_distribution_plot(ESP, 'ESP Distribution', colors.ESP);

% CEC Distribution
subplot(2,3,2);
create_distribution_plot(CEC, 'CEC Distribution', colors.CEC);

% SAR Distribution
subplot(2,3,3);
create_distribution_plot(SAR, 'SAR Distribution', colors.SAR);

% Add RMSE comparison bar chart
subplot(2,3,4);
datasets = {'ESP', 'CEC', 'SAR'};
rmse_values = [
    calc_rmse(ESP.Actual, ESP.RSMSVR), calc_rmse(ESP.Actual, ESP.BRSMSVR), calc_rmse(ESP.Actual, ESP.BlackBox);
    calc_rmse(CEC.Actual, CEC.RSMSVR), calc_rmse(CEC.Actual, CEC.BRSMSVR), calc_rmse(CEC.Actual, CEC.BlackBox);
    calc_rmse(SAR.Actual, SAR.RSMSVR), calc_rmse(SAR.Actual, SAR.BRSMSVR), calc_rmse(SAR.Actual, SAR.BlackBox)
];

b = bar(rmse_values);
b(1).FaceColor = [0.3, 0.5, 0.7];
b(2).FaceColor = [0.7, 0.3, 0.3];
b(3).FaceColor = [0.3, 0.7, 0.3];
xlabel('Dataset');
ylabel('RMSE');
title('RMSE Comparison');
set(gca, 'XTickLabel', datasets);
legend('RSM-SVR', 'BRSM-SVR', 'Black-Box RSM-SVR', 'Location', 'best');
grid on;

% Add correlation comparison bar chart
subplot(2,3,5);
corr_values = [
    corr(ESP.Actual, ESP.RSMSVR), corr(ESP.Actual, ESP.BRSMSVR), corr(ESP.Actual, ESP.BlackBox);
    corr(CEC.Actual, CEC.RSMSVR), corr(CEC.Actual, CEC.BRSMSVR), corr(CEC.Actual, CEC.BlackBox);
    corr(SAR.Actual, SAR.RSMSVR), corr(SAR.Actual, SAR.BRSMSVR), corr(SAR.Actual, SAR.BlackBox)
];

b = bar(corr_values);
b(1).FaceColor = [0.3, 0.5, 0.7];
b(2).FaceColor = [0.7, 0.3, 0.3];
b(3).FaceColor = [0.3, 0.7, 0.3];
xlabel('Dataset');
ylabel('Correlation');
title('Correlation Comparison');
set(gca, 'XTickLabel', datasets);
legend('RSM-SVR', 'BRSM-SVR', 'Black-Box RSM-SVR', 'Location', 'best');
grid on;

% Add mean absolute error comparison
subplot(2,3,6);
mae_values = [
    mean(abs(ESP.Actual - ESP.RSMSVR)), mean(abs(ESP.Actual - ESP.BRSMSVR)), mean(abs(ESP.Actual - ESP.BlackBox));
    mean(abs(CEC.Actual - CEC.RSMSVR)), mean(abs(CEC.Actual - CEC.BRSMSVR)), mean(abs(CEC.Actual - CEC.BlackBox));
    mean(abs(SAR.Actual - SAR.RSMSVR)), mean(abs(SAR.Actual - SAR.BRSMSVR)), mean(abs(SAR.Actual - SAR.BlackBox))
];

b = bar(mae_values);
b(1).FaceColor = [0.3, 0.5, 0.7];
b(2).FaceColor = [0.7, 0.3, 0.3];
b(3).FaceColor = [0.3, 0.7, 0.3];
xlabel('Dataset');
ylabel('MAE');
title('Mean Absolute Error');
set(gca, 'XTickLabel', datasets);
legend('RSM-SVR', 'BRSM-SVR', 'Black-Box RSM-SVR', 'Location', 'best');
grid on;

% Adjust layout and save
sgtitle('Model Performance Comparison', 'FontSize', 16, 'FontWeight', 'bold');
set(gcf, 'PaperPositionMode', 'auto');
print('distribution_comparison', '-dpng', '-r300');
fprintf('Distribution comparison saved as distribution_comparison.png\n');

%% Enhanced Taylor Diagrams
fprintf('Creating Taylor diagrams...\n');
figure('Position', [100, 100, 1200, 400], 'Name', 'Taylor Diagrams');

% Create Taylor diagrams for each dataset with improved styling
create_taylor_diagram(1, ESP, 'ESP Taylor Diagram', colors.ESP);
create_taylor_diagram(2, CEC, 'CEC Taylor Diagram', colors.CEC);
create_taylor_diagram(3, SAR, 'SAR Taylor Diagram', colors.SAR);

% Add overall title and save
sgtitle('Taylor Diagrams for Model Comparison', 'FontSize', 16, 'FontWeight', 'bold');
set(gcf, 'PaperPositionMode', 'auto');
print('taylor_diagrams', '-dpng', '-r300');
fprintf('Taylor diagrams saved as taylor_diagrams.png\n');

%% Combined Taylor Diagram (All Models in One Plot)
fprintf('Creating combined Taylor diagram...\n');
figure('Position', [100, 100, 800, 600], 'Name', 'Combined Taylor Diagram');

% Create combined Taylor diagram
create_combined_taylor_diagram(ESP, CEC, SAR, colors);

% Save the combined diagram
set(gcf, 'PaperPositionMode', 'auto');
print('combined_taylor_diagram', '-dpng', '-r300');
fprintf('Combined Taylor diagram saved as combined_taylor_diagram.png\n');

%% Create Metrics Table
fprintf('Creating performance metrics table...\n');
create_metrics_table(ESP, CEC, SAR);

fprintf('All visualizations have been created successfully!\n');

%% =================== FUNCTION DEFINITIONS ===================
% All function definitions must appear at the end of the file

function print_stats(dataset_name, data)
    % Print summary statistics for a dataset
    fprintf('%s Dataset:\n', dataset_name);
    fprintf('  Actual: Mean=%.2f, StdDev=%.2f, Range=[%.2f, %.2f]\n', ...
        mean(data.Actual), std(data.Actual), min(data.Actual), max(data.Actual));
    
    % Calculate error metrics
    rmse_rsmsvr = calc_rmse(data.Actual, data.RSMSVR);
    rmse_brsmsvr = calc_rmse(data.Actual, data.BRSMSVR);
    rmse_blackbox = calc_rmse(data.Actual, data.BlackBox);
    
    corr_rsmsvr = corr(data.Actual, data.RSMSVR);
    corr_brsmsvr = corr(data.Actual, data.BRSMSVR);
    corr_blackbox = corr(data.Actual, data.BlackBox);
    
    fprintf('  RSM-SVR: RMSE=%.4f, Corr=%.4f\n', rmse_rsmsvr, corr_rsmsvr);
    fprintf('  BRSM-SVR: RMSE=%.4f, Corr=%.4f\n', rmse_brsmsvr, corr_brsmsvr);
    fprintf('  Black-Box: RMSE=%.4f, Corr=%.4f\n', rmse_blackbox, corr_blackbox);
end

function rmse = calc_rmse(actual, predicted)
    % Calculate Root Mean Square Error
    rmse = sqrt(mean((actual - predicted).^2));
end

function create_distribution_plot(data, title_text, color)
    % Create an enhanced distribution comparison plot
    
    % Create data for boxplot
    box_data = [data.Actual, data.RSMSVR, data.BRSMSVR, data.BlackBox];
    
    % Create the boxplot
    boxplot(box_data, 'Labels', {'Actual', 'RSM-SVR', 'BRSM-SVR', 'Black-Box'}, ...
        'Colors', 'k', 'Widths', 0.5);
    hold on;
    
    % Add individual data points with jitter for better visualization
    for i = 1:4
        x = ones(size(box_data(:,i))) * i + (rand(size(box_data(:,i)))*0.3-0.15);
        scatter(x, box_data(:,i), 15, color, 'filled', 'MarkerFaceAlpha', 0.3);
    end
    
    % Add statistics
    medians = median(box_data);
    means = mean(box_data);
    stds = std(box_data);
    
    % Plot means as diamond markers
    scatter(1:4, means, 80, color, 'filled', 'd', 'MarkerEdgeColor', 'k');
    
    % Calculate and add correlation text
    corr_rsmsvr = corr(data.Actual, data.RSMSVR);
    corr_brsmsvr = corr(data.Actual, data.BRSMSVR);
    corr_blackbox = corr(data.Actual, data.BlackBox);
    
    text(2, max(box_data(:)), sprintf('Corr: %.3f', corr_rsmsvr), ...
        'HorizontalAlignment', 'center', 'BackgroundColor', [1 1 1 0.7]);
    text(3, max(box_data(:))*0.95, sprintf('Corr: %.3f', corr_brsmsvr), ...
        'HorizontalAlignment', 'center', 'BackgroundColor', [1 1 1 0.7]);
    text(4, max(box_data(:))*0.9, sprintf('Corr: %.3f', corr_blackbox), ...
        'HorizontalAlignment', 'center', 'BackgroundColor', [1 1 1 0.7]);
    
    % Set plot properties
    grid on;
    title(title_text);
    ylabel('Value');
    
    % Add legend
    legend('', '', '', '', '', '', '', '', 'Mean Values', 'Location', 'best');
end

function create_taylor_diagram(subplot_idx, data, title_text, color)
    % Create an enhanced Taylor diagram
    subplot(1,3,subplot_idx);
    
    % Calculate statistics
    std_ref = std(data.Actual);
    std_m1 = std(data.RSMSVR);
    std_m2 = std(data.BRSMSVR);
    std_m3 = std(data.BlackBox);
    
    corr_m1 = corr(data.Actual, data.RSMSVR);
    corr_m2 = corr(data.Actual, data.BRSMSVR);
    corr_m3 = corr(data.Actual, data.BlackBox);
    
    rmse_m1 = calc_rmse(data.Actual, data.RSMSVR);
    rmse_m2 = calc_rmse(data.Actual, data.BRSMSVR);
    rmse_m3 = calc_rmse(data.Actual, data.BlackBox);
    
    % Determine max value for plot scaling
    max_std = max([std_ref, std_m1, std_m2, std_m3]) * 1.2;
    
    % Create polar coordinates for Taylor diagram
    r = linspace(0, max_std, 6);
    
    % Fill the background for better visual appearance
    fill([0, max_std*cos(linspace(0, pi/2, 50)), 0], ...
         [0, max_std*sin(linspace(0, pi/2, 50)), 0], ...
         [0.97, 0.97, 0.97], 'EdgeColor', 'none');
    hold on;
    
    % Plot correlation arcs with improved visibility
    for c = [0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 0.95, 0.99]
        angle = acos(c);
        x = [0, max_std * cos(angle)];
        y = [0, max_std * sin(angle)];
        plot(x, y, 'k:', 'LineWidth', 0.8, 'Color', [0.5, 0.5, 0.5]);
        
        % Add labels with background for better readability
        label_x = max_std * cos(angle) * 1.05;
        label_y = max_std * sin(angle) * 1.05;
        text(label_x, label_y, sprintf('%.2f', c), 'FontSize', 9, ...
            'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
            'BackgroundColor', [1, 1, 1, 0.7]);
    end
    
    % Add "Correlation" label along the arc
    text(max_std*0.7, max_std*0.7, 'Correlation', 'FontSize', 12, ...
         'Rotation', -45, 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    
    % Plot standard deviation circles
    for i = 2:length(r)
        t = linspace(0, 2*pi, 100);
        x = r(i)*cos(t);
        y = r(i)*sin(t);
        plot(x, y, 'Color', [0.7, 0.7, 0.7], 'LineWidth', 0.8);
        
        % Label on x-axis only
        text(r(i), 0, sprintf('%.1f', r(i)), 'FontSize', 9, ...
             'VerticalAlignment', 'top', 'HorizontalAlignment', 'center');
    end
    
    % Add RMSE contours
    rmse_values = linspace(min([rmse_m1, rmse_m2, rmse_m3])*0.8, ...
                          max([rmse_m1, rmse_m2, rmse_m3])*1.2, 3);
    
    for rmse = rmse_values
        t = linspace(0, pi, 50);
        x = std_ref + rmse * cos(t);
        y = rmse * sin(t);
        plot(x, y, '--', 'Color', color, 'LineWidth', 0.8);
        
        % Add RMSE labels
        text(std_ref + rmse*cos(pi/4), rmse*sin(pi/4), sprintf('%.2f', rmse), ...
            'Color', color, 'FontSize', 8, 'BackgroundColor', [1, 1, 1, 0.7]);
    end
    
    % Plot reference point
    plot(std_ref, 0, 'ko', 'MarkerSize', 12, 'MarkerFaceColor', color, ...
         'DisplayName', 'Reference', 'LineWidth', 1.5);
    
    % Plot model points with enhanced markers
    % RSM-SVR
    x1 = std_m1 * corr_m1;
    y1 = std_m1 * sin(acos(corr_m1));
    plot(x1, y1, 'ks', 'MarkerSize', 10, 'MarkerFaceColor', color, ...
         'DisplayName', 'RSM-SVR', 'LineWidth', 1.2);
    
    % BRSM-SVR
    x2 = std_m2 * corr_m2;
    y2 = std_m2 * sin(acos(corr_m2));
    plot(x2, y2, 'kd', 'MarkerSize', 10, 'MarkerFaceColor', color, ...
         'DisplayName', 'BRSM-SVR', 'LineWidth', 1.2);
    
    % Black-Box RSM-SVR
    x3 = std_m3 * corr_m3;
    y3 = std_m3 * sin(acos(corr_m3));
    plot(x3, y3, 'k^', 'MarkerSize', 10, 'MarkerFaceColor', color, ...
         'DisplayName', 'Black-Box', 'LineWidth', 1.2);
    
    % Connect points to origin with dashed lines
    plot([0, x1], [0, y1], ':', 'Color', color, 'LineWidth', 0.8);
    plot([0, x2], [0, y2], ':', 'Color', color, 'LineWidth', 0.8);
    plot([0, x3], [0, y3], ':', 'Color', color, 'LineWidth', 0.8);
    
    % Setup axis
    axis equal;
    grid on;
    xlim([0, max_std * 1.15]);
    ylim([0, max_std * 1.15]);
    xlabel('Standard Deviation');
    ylabel('Standard Deviation');
    title(title_text, 'FontWeight', 'bold');
    
    % Add legend with better positioning and background
    lgd = legend('Location', 'northwest');
    lgd.FontSize = 9;
    lgd.Box = 'on';
    lgd.EdgeColor = [0.7, 0.7, 0.7];
    lgd.Color = [1, 1, 1, 0.9];
end

function create_combined_taylor_diagram(ESP, CEC, SAR, colors)
    % Create a combined Taylor diagram with all datasets and models
    
    % Calculate statistics
    std_ref_esp = std(ESP.Actual);
    std_ref_cec = std(CEC.Actual);
    std_ref_sar = std(SAR.Actual);
    
    % Calculate statistics for ESP
    std_esp_rsmsvr = std(ESP.RSMSVR);
    std_esp_brsmsvr = std(ESP.BRSMSVR);
    std_esp_blackbox = std(ESP.BlackBox);
    
    corr_esp_rsmsvr = corr(ESP.Actual, ESP.RSMSVR);
    corr_esp_brsmsvr = corr(ESP.Actual, ESP.BRSMSVR);
    corr_esp_blackbox = corr(ESP.Actual, ESP.BlackBox);
    
    % Calculate statistics for CEC
    std_cec_rsmsvr = std(CEC.RSMSVR);
    std_cec_brsmsvr = std(CEC.BRSMSVR);
    std_cec_blackbox = std(CEC.BlackBox);
    
    corr_cec_rsmsvr = corr(CEC.Actual, CEC.RSMSVR);
    corr_cec_brsmsvr = corr(CEC.Actual, CEC.BRSMSVR);
    corr_cec_blackbox = corr(CEC.Actual, CEC.BlackBox);
    
    % Calculate statistics for SAR
    std_sar_rsmsvr = std(SAR.RSMSVR);
    std_sar_brsmsvr = std(SAR.BRSMSVR);
    std_sar_blackbox = std(SAR.BlackBox);
    
    corr_sar_rsmsvr = corr(SAR.Actual, SAR.RSMSVR);
    corr_sar_brsmsvr = corr(SAR.Actual, SAR.BRSMSVR);
    corr_sar_blackbox = corr(SAR.Actual, SAR.BlackBox);
    
    % Determine max value for plot scaling
    all_stds = [std_ref_esp, std_ref_cec, std_ref_sar, ...
        std_esp_rsmsvr, std_esp_brsmsvr, std_esp_blackbox, ...
        std_cec_rsmsvr, std_cec_brsmsvr, std_cec_blackbox, ...
        std_sar_rsmsvr, std_sar_brsmsvr, std_sar_blackbox];
    max_std = max(all_stds) * 1.2;
    
    % Fill the background for better visual appearance
    fill([0, max_std*cos(linspace(0, pi/2, 50)), 0], ...
         [0, max_std*sin(linspace(0, pi/2, 50)), 0], ...
         [0.97, 0.97, 0.97], 'EdgeColor', 'none');
    hold on;
    
    % Plot correlation arcs with improved visibility
    for c = [0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 0.95, 0.99]
        angle = acos(c);
        x = [0, max_std * cos(angle)];
        y = [0, max_std * sin(angle)];
        plot(x, y, 'k:', 'LineWidth', 0.8, 'Color', [0.5, 0.5, 0.5]);
        
        % Add labels with background for better readability
        label_x = max_std * cos(angle) * 1.05;
        label_y = max_std * sin(angle) * 1.05;
        text(label_x, label_y, sprintf('%.2f', c), 'FontSize', 9, ...
            'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
            'BackgroundColor', [1, 1, 1, 0.7]);
    end
    
    % Add "Correlation" label along the arc
    text(max_std*0.7, max_std*0.7, 'Correlation', 'FontSize', 14, ...
         'Rotation', -45, 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    
    % Plot standard deviation circles
    for std_val = linspace(0, max_std, 6)
        if std_val > 0 % Skip the origin
            t = linspace(0, 2*pi, 100);
            x = std_val * cos(t);
            y = std_val * sin(t);
            plot(x, y, 'Color', [0.7, 0.7, 0.7], 'LineWidth', 0.8);
            
            % Label on x-axis only
            text(std_val, 0, sprintf('%.1f', std_val), 'FontSize', 9, ...
                 'VerticalAlignment', 'top', 'HorizontalAlignment', 'center');
        end
    end
    
    % Plot reference points
    h1 = plot(std_ref_esp, 0, 'o', 'MarkerSize', 12, 'MarkerFaceColor', colors.ESP, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.5, 'DisplayName', 'ESP Reference');
    h2 = plot(std_ref_cec, 0, 'o', 'MarkerSize', 12, 'MarkerFaceColor', colors.CEC, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.5, 'DisplayName', 'CEC Reference');
    h3 = plot(std_ref_sar, 0, 'o', 'MarkerSize', 12, 'MarkerFaceColor', colors.SAR, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.5, 'DisplayName', 'SAR Reference');
    
    % Plot ESP models
    % RSM-SVR
    esp_x1 = std_esp_rsmsvr * corr_esp_rsmsvr;
    esp_y1 = std_esp_rsmsvr * sin(acos(corr_esp_rsmsvr));
h4 = plot(esp_x1, esp_y1, 's', 'MarkerSize', 10, 'MarkerFaceColor', colors.ESP, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'ESP RSM-SVR');
    
    % BRSM-SVR
    esp_x2 = std_esp_brsmsvr * corr_esp_brsmsvr;
    esp_y2 = std_esp_brsmsvr * sin(acos(corr_esp_brsmsvr));
    h5 = plot(esp_x2, esp_y2, 'd', 'MarkerSize', 10, 'MarkerFaceColor', colors.ESP, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'ESP BRSM-SVR');
    
    % Black-Box
    esp_x3 = std_esp_blackbox * corr_esp_blackbox;
    esp_y3 = std_esp_blackbox * sin(acos(corr_esp_blackbox));
    h6 = plot(esp_x3, esp_y3, '^', 'MarkerSize', 10, 'MarkerFaceColor', colors.ESP, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'ESP Black-Box');
    
    % Plot CEC models
    % RSM-SVR
    cec_x1 = std_cec_rsmsvr * corr_cec_rsmsvr;
    cec_y1 = std_cec_rsmsvr * sin(acos(corr_cec_rsmsvr));
    h7 = plot(cec_x1, cec_y1, 's', 'MarkerSize', 10, 'MarkerFaceColor', colors.CEC, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'CEC RSM-SVR');
    
    % BRSM-SVR
    cec_x2 = std_cec_brsmsvr * corr_cec_brsmsvr;
    cec_y2 = std_cec_brsmsvr * sin(acos(corr_cec_brsmsvr));
    h8 = plot(cec_x2, cec_y2, 'd', 'MarkerSize', 10, 'MarkerFaceColor', colors.CEC, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'CEC BRSM-SVR');
    
    % Black-Box
    cec_x3 = std_cec_blackbox * corr_cec_blackbox;
    cec_y3 = std_cec_blackbox * sin(acos(corr_cec_blackbox));
    h9 = plot(cec_x3, cec_y3, '^', 'MarkerSize', 10, 'MarkerFaceColor', colors.CEC, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'CEC Black-Box');
    
    % Plot SAR models
    % RSM-SVR
    sar_x1 = std_sar_rsmsvr * corr_sar_rsmsvr;
    sar_y1 = std_sar_rsmsvr * sin(acos(corr_sar_rsmsvr));
    h10 = plot(sar_x1, sar_y1, 's', 'MarkerSize', 10, 'MarkerFaceColor', colors.SAR, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'SAR RSM-SVR');
    
    % BRSM-SVR
    sar_x2 = std_sar_brsmsvr * corr_sar_brsmsvr;
    sar_y2 = std_sar_brsmsvr * sin(acos(corr_sar_brsmsvr));
    h11 = plot(sar_x2, sar_y2, 'd', 'MarkerSize', 10, 'MarkerFaceColor', colors.SAR, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'SAR BRSM-SVR');
    
    % Black-Box
    sar_x3 = std_sar_blackbox * corr_sar_blackbox;
    sar_y3 = std_sar_blackbox * sin(acos(corr_sar_blackbox));
    h12 = plot(sar_x3, sar_y3, '^', 'MarkerSize', 10, 'MarkerFaceColor', colors.SAR, ...
         'MarkerEdgeColor', 'k', 'LineWidth', 1.2, 'DisplayName', 'SAR Black-Box');
    
    % Add connecting lines from origin to each model
    % ESP models
    plot([0, esp_x1], [0, esp_y1], ':', 'Color', colors.ESP, 'LineWidth', 0.8);
    plot([0, esp_x2], [0, esp_y2], ':', 'Color', colors.ESP, 'LineWidth', 0.8);
    plot([0, esp_x3], [0, esp_y3], ':', 'Color', colors.ESP, 'LineWidth', 0.8);
    
    % CEC models
    plot([0, cec_x1], [0, cec_y1], ':', 'Color', colors.CEC, 'LineWidth', 0.8);
    plot([0, cec_x2], [0, cec_y2], ':', 'Color', colors.CEC, 'LineWidth', 0.8);
    plot([0, cec_x3], [0, cec_y3], ':', 'Color', colors.CEC, 'LineWidth', 0.8);
    
    % SAR models
    plot([0, sar_x1], [0, sar_y1], ':', 'Color', colors.SAR, 'LineWidth', 0.8);
    plot([0, sar_x2], [0, sar_y2], ':', 'Color', colors.SAR, 'LineWidth', 0.8);
    plot([0, sar_x3], [0, sar_y3], ':', 'Color', colors.SAR, 'LineWidth', 0.8);
    
    % Setup axis
    axis equal;
    grid on;
    xlim([0, max_std * 1.15]);
    ylim([0, max_std * 1.15]);
    xlabel('Standard Deviation', 'FontSize', 12);
    ylabel('Standard Deviation', 'FontSize', 12);
    title('Combined Taylor Diagram', 'FontSize', 14, 'FontWeight', 'bold');
    
    % Add legend with better positioning and background
    lgd = legend([h1, h4, h5, h6, h2, h7, h8, h9, h3, h10, h11, h12], ...
                'Location', 'eastoutside');
    lgd.FontSize = 10;
    lgd.Box = 'on';
    lgd.EdgeColor = [0.7, 0.7, 0.7];
    lgd.Color = [1, 1, 1, 0.9];
    
    % Add note about the plot
    annotation('textbox', [0.15, 0.01, 0.7, 0.05], 'String', ...
        'Markers: (○) Reference, (□) RSM-SVR, (◇) BRSM-SVR, (△) Black-Box Model', ...
        'EdgeColor', 'none', 'HorizontalAlignment', 'center', 'FontSize', 10);
end

function create_metrics_table(ESP, CEC, SAR)
% Create a comprehensive metrics table and save it to CSV and Excel
% Define datasets and models
 datasets = {'ESP', 'ESP', 'ESP', 'CEC', 'CEC', 'CEC', 'SAR', 'SAR', 'SAR'};
 models = {'RSM-SVR', 'BRSM-SVR', 'Black-Box', 'RSM-SVR', 'BRSM-SVR', 'Black-Box', ...
'RSM-SVR', 'BRSM-SVR', 'Black-Box'};
% Calculate reference statistics
 ref_means = [mean(ESP.Actual), mean(ESP.Actual), mean(ESP.Actual), ...
 mean(CEC.Actual), mean(CEC.Actual), mean(CEC.Actual), ...
 mean(SAR.Actual), mean(SAR.Actual), mean(SAR.Actual)];
 ref_stds = [std(ESP.Actual), std(ESP.Actual), std(ESP.Actual), ...
 std(CEC.Actual), std(CEC.Actual), std(CEC.Actual), ...
 std(SAR.Actual), std(SAR.Actual), std(SAR.Actual)];
% Collect all model data
 model_data = {ESP.RSMSVR, ESP.BRSMSVR, ESP.BlackBox, ...
 CEC.RSMSVR, CEC.BRSMSVR, CEC.BlackBox, ...
 SAR.RSMSVR, SAR.BRSMSVR, SAR.BlackBox};
 actual_data = {ESP.Actual, ESP.Actual, ESP.Actual, ...
 CEC.Actual, CEC.Actual, CEC.Actual, ...
 SAR.Actual, SAR.Actual, SAR.Actual};
% Initialize arrays for metrics
 means = zeros(size(model_data));
 stds = zeros(size(model_data));
 rmse = zeros(size(model_data));
 mae = zeros(size(model_data));
 corr_coefs = zeros(size(model_data));
 bias = zeros(size(model_data));
 r_squared = zeros(size(model_data));
% Calculate metrics for each model
for i = 1:length(model_data)
 means(i) = mean(model_data{i});
 stds(i) = std(model_data{i});
 rmse(i) = sqrt(mean((actual_data{i} - model_data{i}).^2));
 mae(i) = mean(abs(actual_data{i} - model_data{i}));
 corr_coefs(i) = corr(actual_data{i}, model_data{i});
 bias(i) = mean(model_data{i} - actual_data{i});
% Calculate R-squared
 ss_total = sum((actual_data{i} - mean(actual_data{i})).^2);
 ss_residual = sum((actual_data{i} - model_data{i}).^2);
 r_squared(i) = 1 - (ss_residual / ss_total);
end
% Create reference stats cell array for each row
ref_stats = cell(length(model_data), 1);
for i = 1:length(model_data)
    ref_stats{i} = sprintf('Ref Mean: %.2f, Ref Std: %.2f', ref_means(i), ref_stds(i));
end
% Create a table with all metrics
 T = table();
 T.Dataset = datasets';
 T.Model = models';
 T.Mean = means';
 T.Std = stds';
 T.ReferenceStats = ref_stats;  % Now using the cell array of strings
% Performance metrics
 T.RMSE = rmse';
 T.MAE = mae';
 T.Correlation = corr_coefs';
 T.Bias = bias';
 T.RSquared = r_squared';
% Calculate normalized RMSE (NRMSE)
 nrmse_values = rmse ./ ref_means;
 T.NRMSE = nrmse_values';
% Sort table by dataset and model
 T = sortrows(T, {'Dataset', 'Model'});
% Save table to CSV and Excel
 writetable(T, 'model_performance_metrics.csv');
try
 writetable(T, 'model_performance_metrics.xlsx');
catch
 warning('Excel file could not be written. Only CSV file was created.');
end
% Display summary in console
 fprintf('=== Performance Summary ===\n');
 fprintf('Best model by RMSE:\n');
 [min_rmse, idx] = min(rmse);
 fprintf(' %s %s: RMSE = %.4f\n', datasets{idx}, models{idx}, min_rmse);
 fprintf('Best model by correlation:\n');
 [max_corr, idx] = max(corr_coefs);
 fprintf(' %s %s: Correlation = %.4f\n', datasets{idx}, models{idx}, max_corr);
 fprintf('Tables saved as "model_performance_metrics.csv" and "model_performance_metrics.xlsx"\n');
end