% Enhanced Soil Analysis with Improved Visualizations
% This script analyzes soil composition and properties, classifies soil textures,
% and generates publication-quality figures for data visualization.

% Clear workspace and set random seed
clear; clc; close all;

% Set figure defaults for consistent, publication-quality visualizations
set(0, 'DefaultFigureColor', 'white');
set(0, 'DefaultAxesFontName', 'Arial');
set(0, 'DefaultTextFontName', 'Arial');
set(0, 'DefaultLineLineWidth', 1.5);
set(0, 'DefaultAxesLineWidth', 1.2);
set(0, 'DefaultAxesBox', 'on');

% Define color scheme for consistent use across plots
color_scheme = [
    0.0000, 0.4470, 0.7410;  % Blue
    0.8500, 0.3250, 0.0980;  % Orange
    0.9290, 0.6940, 0.1250;  % Yellow
    0.4940, 0.1840, 0.5560;  % Purple
    0.4660, 0.6740, 0.1880;  % Green
    0.3010, 0.7450, 0.9330;  % Light Blue
    0.6350, 0.0780, 0.1840;  % Dark Red
];

% Define the complete dataset
data = [
%Clay	%Silt	%Sand	CaCO3	PH	EC(mS)	%OM	SAR	CEC	ESP
18	32	50	16.5	8.4	72	1.1	22	44	25
12	54	34	18	7.4	2	0.8	11	2	13
10	49	41	17.5	8.7	7	0.4	17	11	19
6	22	72	16.5	8.6	3	0.3	13	13	15
12	24	64	22.5	8.5	36	0.5	16	16	18
40	29	31	3.5	8.4	74	0.6	32	18	35
16	61	23	22	8.3	3	0.4	8	22	10
22	67	11	1.5	10	26	0.2	25	22	27
13	13	74	13.5	8.5	2	0.3	9	9	12
8	14	78	25	7.9	41	0.4	13	2	15
10	30	60	19.5	8.5	3	0.5	6	9	8
30	44	26	21.5	8	31	0.5	13	35	15
6	10	84	20	8.5	72	0.3	30	20	33
18	34	48	14.5	8.5	2	0.4	7	21	9
18	59	23	2	8.5	6	0.9	11	24	13
26	47	27	19	8.5	22	0.4	16	16	18
47	20	53	16.5	7.8	48	0.8	9	13	11
30	27	43	11.5	7.5	76	0.2	15	24	17
32	37	31	20	8.4	5	0.5	6	21	8
24	12	64	18	8.3	9	1.2	7	7	9
12	35	53	18.5	8.4	5	1.3	9	4	11
8	11	81	27.5	8	21	0.2	7	11	9
10	9	81	24	7.4	9	0.5	6	14	7
17	35	48	21.5	8.5	22	0.4	17	23	19
26	27	47	24.5	7.9	47	0.5	15	4	18
10	26	64	23.5	8.5	8	0.5	9	14	11
20	27	53	25.5	8.6	4	0.3	16	16	19
16	23	61	20.5	8.1	11	0.3	8	23	10
18	47	35	24	8	6	1	11	12	13
16	31	53	23	8.4	5	0.6	8	17	9
18	30	53	10	8.3	4	0.4	9	2	10
10	16	74	26.5	6.5	2	0.4	6	19	8
8	14	78	26.5	8.6	4	0.8	10	16	12
10	19	71	14.5	8.5	6	0.6	9	13	12
12	39	49	24.5	8.4	12	0.8	7	16	9
20	25	55	25	8.3	55	0.3	6	5	9
10	12	78	26.5	8.2	14	0.5	14	26	16
16	50	34	23.5	8.2	13	0.5	7	15	9
8	8	84	25	8.6	5	0.6	15	13	17
12	23	65	4	8.2	15	0.5	3	24	4
9	19	72	25.5	8.3	14	0.8	18	15	21
10	18	72	25.5	7.8	7	0.5	10	17	12
15	11	74	27	8.5	54	0.5	17	27	20
12	28	60	25.5	8.6	4	0.7	9	26	11
24	15	61	25	7.9	65	0.5	22	15	25
16	13	71	25.5	8.8	4	0.4	13	11	15
10	10	80	23.5	8.7	4	0.5	18	10	20
28	41	31	24.5	8.4	2	0.5	8	13	10
8	17	75	26.5	8.5	2	0.3	16	7	19
8	17	75	24.5	8.2	16	0.4	9	12	10
12	35	53	23	8.3	31	0.5	20	14	24
24	13	63	25.5	8.3	67	0.6	24	26	28
10	31	59	26.5	8.1	13	0.3	8	13	10
10	22	68	21	8.8	2	0.2	12	14	14
16	55	29	21.5	8	43	0.3	14	24	16
16	5	79	20	8.3	8	0.3	8	9	10
10	30	60	21.5	8.5	3	0.5	10	5	12
14	52	34	17	8.6	2	0.5	8	22	10
10	27	63	24.5	8.7	10	0.6	4	21	5
10	19	81	27	8.6	4	0.4	15	13	18
12	31	57	24	8.2	10	0.6	7	15	9
10	23	67	5	8.5	4	0.5	10	22	12
8	21	71	25	8.6	1	0.6	11	13	14
8	11	81	23.5	8.5	7	0.6	15	11	17
20	31	49	18	8.1	4	0.6	8	22	10
20	41	39	18.5	8.2	1	0.5	9	34	11
8	9	83	24.5	8.1	23	0	11	18	13
12	5	83	21	8.4	6	0.7	12	3	13
20	44	36	10.5	8.4	57	0.7	28	3	32
26	9	65	22.5	8.3	66	0.9	22	2	25
12	30	58	22.5	8.4	27	0.4	29	23	33
16	41	43	21.5	8.7	1	0.5	12	4	15
16	33	51	21.5	8	3	0.3	9	8	11
14	41	45	19	8.3	15	0.6	12	12	14
12	35	53	22	8.5	1	0.3	7	15	10
16	34	50	17	8.5	3	0.7	11	17	13
8	11	81	19.5	8.5	2	0.8	7	22	9
16	35	49	27.5	8.2	8	0.6	7	27	9
10	18	72	22	8.5	2	0.4	9	15	11
16	30	54	4	8.1	62	1.1	9	13	12
3	66	31	25.5	8.3	71	0.5	7	1	10
12	26	62	21.5	8.6	19	0.5	9	16	11
10	35	55	18	8.5	27	0.7	3	25	4
21	53	26	8.5	8.7	1	0.5	8	21	10
16	35	49	4	8.4	10	0.5	9	19	11
24	59	17	17.5	8.1	34	0.5	11	23	13
16	52	32	18	8.4	2	0.7	13	13	15
22	57	21	17.5	8.2	6	0.6	8	17	10
14	45	41	19.5	8.5	2	0.3	8	17	10
16	47	37	21	8.2	3	0.9	9	27	11
26	24	50	19	8.6	52	0.7	21	2	25
10	26	64	21.5	8.6	2	0.4	25	23	29
14	46	40	23	8.3	28	0.1	12	16	15
18	38	46	16	8.4	37	0.5	14	17	17
16	28	56	20	8.6	2	0.6	3	14	4
16	49	35	17	8.6	2	0.5	8	15	9
22	57	21	22	8.5	3	0.5	14	26	17
8	17	75	24.5	8	3	0.1	12	16	14
22	5	73	22.5	8.1	5	0.2	11	5	13
12	47	41	20.5	8.3	4	0.1	5	22	7
12	17	71	23	8	19	0.3	13	4	15
16	44	40	20	8.5	2	0.6	2	35	3
30	55	15	19.5	8.6	20	0.5	8	16	10
26	50	24	18.5	8.1	37	0.9	17	16	21
14	36	50	1.5	8.2	1	0.6	11	20	14
14	38	48	11	8.1	21	0.6	11	18	13
9	29	62	18.5	8.3	2	0.3	6	12	9
16	62	22	17.5	8.2	3	0.6	6	20	8
24	51	25	18	8.2	13	0.4	13	32	15
12	49	39	22.5	8.5	2	0.8	2	21	3
16	44	40	20	8.3	1	0.3	5	29	7
12	28	60	20.5	8.5	2	1.4	6	26	8
8	17	75	26.5	8.4	5	0.5	11	15	14
20	31	49	15.5	8.4	2	0	12	17	15
18	34	48	20	7.8	22	0.5	2	22	3
22	55	23	21	8	18	0.6	9	1	10
10	9	81	24.5	8.2	1	1	3	14	4
10	19	71	26	8.5	2	0.4	8	4	10
18	48	34	20.5	8.2	9	0.9	9	19	11
21	51	28	4.5	8.6	2	0.4	7	15	9
22	37	41	18	8.1	46	1	31	14	34
14	23	63	18	8.1	37	0.4	15	12	17
10	29	61	26.5	8.1	15	0.3	5	16	7
15	21	64	14	8.3	1	0.7	12	18	14
8	37	55	20	9	4	0.3	17	27	19
10	29	61	21.5	8.4	29	0.4	4	2	5
12	21	67	22.5	8.4	3	0.5	8	7	10
22	47	31	19	8.1	9	0.2	6	10	7
1	5.5	93.5	29	7	11.3	0.4	24	6.5	28
2	7.5	90.5	22.5	7.1	16.7	0.4	16	6.2	20
7	4.5	88.5	26.5	7.2	22.8	0.6	9	13	11
7.5	4	88.5	29.5	7.1	16.7	0.6	25	12	29
9.5	16	74.5	26.5	7	39.8	0.5	27	12	31
0	9.5	90.5	21.5	8.8	3.8	0.4	34	2.2	40
3	9.5	87.5	30	7.1	7.6	0.3	27	8.6	31
6	17.5	76.5	29.5	6.9	12.2	0.6	10	13.6	13
1	6.5	92.5	18.5	7.4	25.7	0.3	13	5.5	16
3	13.5	83.5	32	7.1	14.2	0.6	4	11	6
6	16.5	77.5	25	6.9	13.2	1.3	10	16.5	13
1	3	96	37.5	6.7	4.5	0.2	8	3	10
6	15	79	27	8.2	17.9	0.4	33	11	38
11.5	2	86.5	24	8.1	50.9	0.5	11	13.5	14
6	9.8	84.3	22	8.1	6.6	0.3	10	6.5	12
4	14	82	23.5	8.5	6.6	0.2	11	5	14
5	9.5	85	29.5	8	30.7	0.4	12	9.5	15
3	1	96	10	8.5	3.8	0.3	13	6	15
3	15	82	19	8.2	25.5	0.5	5	8	7
6.5	17	76.5	30	8.5	5.5	0.8	7	14.8	9
6.5	16.5	77	26	7.9	15.5	0.2	23	6.5	27
6	21	73	20	8.3	9.7	0.3	31	9	37
1.5	7.5	91	35	8	2.7	0.3	10	3	12
2	4	94	36	8.4	3	0.1	14	3	17
8.5	17.5	74	26.5	8.5	3.9	0.6	20	12.5	24
2.5	10.5	78	30.5	7.8	4.3	0.4	16	6	18
5.5	19.5	75	33	8.3	6.6	0.3	26	9	30
0.5	7.5	92	30.5	8	7.2	0.2	11	3	13
5.5	8.5	86	22.5	10.2	61	0.2	31	5	36
1	4	95	34.5	8.1	3.8	0.3	33	6	38
2.5	5.5	92	15.5	7.5	2.6	0.4	25	6.5	29
2	7	91	36	8.8	49.2	0.4	11	6.8	13
10.5	10.5	79	23.5	7.8	9.2	0.8	30	12	34
11.5	13.5	75	26	8	11.7	0.7	10	11.5	12
8.5	15.5	86	28.5	8.5	13.6	0.8	11	15	13
4.5	10.5	85	27.5	7.9	39.8	0.4	11	8	13
8.5	16.5	75	27	8.4	19.2	0.5	14	12.8	17
6.5	11.5	82	31.5	7.4	14.5	0.5	10	13	12
6	13	81	18.5	7.5	45.4	0.5	11	9	14
6.5	14.5	79	30	7.8	5.7	0.3	28	10	32
4	16	80	9	8.1	45	0.3	37	8	41
4.5	11.5	84	16.5	8.2	6.6	0.1	13	6	15
3	16	81	19	8.3	14.6	0.3	29	7	34
2.5	7.5	90	21.5	7.9	50.1	0.2	29	5	35
6.5	12.5	81	17.5	7.5	11	0.6	11	11.4	13
11.5	11.5	77	29.5	8.5	9	0.4	24	12	28
7.5	12.5	80	8	8.7	8.5	0.7	27	11.4	31
3.5	14.5	82	22.5	9.3	19.2	0.2	14	5	16
10.3	15.5	74	19.5	7.7	26.3	0.2	26	9	29
9	10	81	20	8.1	14.4	0.2	28	7	34
2	21	77	19	7.7	59.2	0.6	28	9	33
5	20	75	17.5	8.3	8.9	0.6	15	11.4	18
7	14	79	18.5	7.8	13.9	0.6	27	9.4	31
2	4	94	29	8.7	2.7	0.4	16	4.5	20
6	10	84	18	7.8	31.6	0.1	12	6	14
11	12	77	20	8.3	5.3	0.6	20	10.5	24
5	15	80	17	8	63	1	10	13	12
2.5	19.5	78	17.5	8	7.8	0.6	18	9	21
10.5	10.5	79	17	7.6	13.1	0.5	12	13	14
9	14	77	14.5	8.3	30.8	0.8	16	14	19
2	19	79	20	8.1	64	0.7	38	12	44
8	7	85	16.5	8.4	8.7	0.1	37	7	41
4	10	86	19	7.6	13.4	0.4	11	8.8	13
4	18.5	77.5	31.5	8.5	9.6	0.8	11	10.5	14
4.5	14	81.5	10.5	8.1	4.6	0.5	23	9	26
4.5	19	76.5	23.5	8.4	4.3	0.5	13	8.6	16
5	16.5	78.5	19.3	8.3	13.8	0.7	11	10	13
10.5	9	80.5	19	8	42.1	0.6	11	13	13
2.5	15	82.5	12.5	7.9	6.3	0.6	11	8	13
4.5	15	80.5	20	7.6	5.1	0.6	11	11.4	13
1.5	18	82	20.5	8.3	11.2	0.2	18	4	22
5.5	12	82.5	18	8.1	18	0.5	11	8.2	13
12.5	12.5	74.5	21.5	8.2	6.3	0.8	17	13.8	20
7.5	15	77.5	19	7.9	33.2	0.7	11	8.4	13
2	6.5	91.5	13	8.5	2.4	0.3	11	6.8	13
1.5	13	85.5	17.5	8.3	16.8	0.7	11	6.6	13
1.5	11	87.5	21.5	8.5	3.2	0.4	14	5.6	17
2.5	19	78.5	22.5	8.5	13.4	0.3	12	7.2	14
10.5	8.5	81	19	8.4	3.4	0.8	12	12	14
0.5	20.5	79	18.5	8.2	8.4	0.6	35	6.6	40
9.5	15.5	75	21	8.2	9.9	0.6	12	11	14
0.5	15.5	84	16	8.3	3.3	0.5	13	6	15
6.5	10.5	83	19	8.3	5	0.4	10	9	12
2.5	6.5	91	20	7.5	10.2	0.5	11	5.6	13
1.5	15.5	83	20.5	7.9	8.9	0.4	21	6.8	25
1.5	21	77.5	20	8.5	8.7	0.2	14	5.8	17
2.5	17.5	80	20.5	8	9.8	0.5	28	6.8	32
3.5	15.5	81	18	8.2	6.3	0.5	30	3.5	34
10.5	14.5	75	20	8.6	3	1	13	14.5	15
2.5	15.5	82	22.5	8.5	9.4	0.2	17	5.4	20
17.5	8.5	74	19.5	8	20	0.4	26	14	29
2.5	17.5	80	15	7	6.8	0.4	28	3.4	32
0.5	9.5	90	18	8.2	10.4	0.2	12	2.8	14
4.5	20.5	75	18.5	7.2	10.3	0.3	25	7	29
4.5	11.5	84	18.5	8.3	3.5	0.3	30	8.6	36
3.5	14.5	82	20	8.6	8.3	0.4	27	8	32
5.5	13.5	81	21	7.5	5.9	0.3	8	4.6	9
2.5	12.5	85	18	7.4	10.3	0.3	23	8	26
0.5	7.5	92	20.5	8.2	7.3	0.3	7	5	8
0.5	12.5	83	17.5	8	15	0.2	28	2	32
2.5	10.5	87	17.5	7.2	36.5	0.5	13	9.6	15
1.5	16.5	84	18.5	8.5	17.8	0.6	26	6.5	29
2.5	6.5	91	22.5	8.3	3.9	0.3	28	5	33
2.5	9.5	88	19.5	7.4	44.3	0.3	9	3	10
3.5	8.5	88	23.5	8.5	14.5	0.3	24	6.2	27
0.5	18.5	81	27.5	8	12.2	0.5	35	5	39
1.5	9.5	89	17	7.4	5.8	0.3	17	6	20
3.5	17.5	79	22	7.6	4.8	0.5	31	6.5	36
1.5	6.5	92	21	7.7	8.5	0.2	27	4	31
0.5	8.5	91	18	7.2	8.1	0.3	24	6.5	27
2.5	11.5	86	18.5	7.3	4.7	0.2	19	5.5	22
1.5	7.5	91	17	7.4	7.3	0.3	12	8	13
1.5	11.5	87	17	7.4	7.4	0.5	12	9	14
3.5	13	83.5	20	8.1	7.8	0.4	25	7.2	29
2.5	16.5	81	20.5	7.4	39.5	1.1	12	11	13
8.5	15.5	76	15	7.9	15.7	0.7	28	10	32
2.5	11.5	86	16	7.6	2.5	0.5	28	9.8	33
0.5	12.5	87	19	7.5	19.9	0.1	34	3	38
1.5	17.5	81	16	8	19.5	0.3	33	6	37
6	19	75	16.5	7.3	13.6	0.4	9	8	11
3.5	15.5	81	20	7.8	4.1	0.3	8	6.9	10
1.5	9.5	89	16	8.4	3.2	0.6	10	9	12
0.5	3.5	96	13.5	7.3	5.2	0.5	11	7	13
3.5	20.5	76	17	8.2	17.4	0.7	11	11.5	13
2.5	9.5	88	21	7.9	40	0.3	13	6.5	15
13.5	10.5	76	20	7.3	8.2	0.5	11	14	12
3.5	11.5	85	21	8.8	8	0.4	13	6	15
10	13	77	16	8.3	11.5	0.7	13	12.5	15
6.5	13.5	80	14	8.6	10.1	0.6	11	9	12
11	10	79	17.5	8.4	3.2	0.6	12	11	13
];

% Column names for better reference
col_names = {'Clay', 'Silt', 'Sand', 'CaCO3', 'pH', 'EC', 'OM', 'SAR', 'CEC', 'ESP'};

% Extract columns
clay = data(:,1);
silt = data(:,2);
sand = data(:,3);
caco3 = data(:,4);
ph = data(:,5);
ec = data(:,6);
om = data(:,7);
sar = data(:,8);
cec = data(:,9);
esp = data(:,10);

% Validate data - ensure soil texture components sum to 100%
total = clay + silt + sand;
if any(abs(total - 100) > 0.1)
    warning('Some samples do not sum to 100%. Normalizing...');
    clay = clay ./ total * 100;
    silt = silt ./ total * 100;
    sand = sand ./ total * 100;
end

% Function to classify soil textures
texture_classes = cell(size(sand));
for i = 1:length(sand)
    texture_classes{i} = determineTextureClass(sand(i), silt(i), clay(i));
end

% Convert to categorical for analysis
textures = categorical(texture_classes);

% Get unique classes and counts
[unique_textures, ~, ic] = unique(textures);
class_counts = histcounts(ic, 1:length(unique_textures)+1);

%% 1. SOIL TEXTURE ANALYSIS

% Figure 1: Enhanced Soil Texture Triangle with USDA boundaries
figure('Position', [100 100 900 800], 'Name', 'Soil Texture Triangle');
plotSoilTriangleWithBoundaries(sand, silt, clay, textures, color_scheme);
title('Soil Texture Triangle (USDA Classification)', 'FontSize', 16, 'FontWeight', 'bold');
set(gca, 'FontSize', 12);
set(findobj(gca, 'type', 'text'), 'FontSize', 12);

% Save in multiple formats for publication
saveas(gcf, 'Fig1_SoilTriangle.fig');
saveas(gcf, 'Fig1_SoilTriangle.png');
print('-dpdf', '-r300', 'Fig1_SoilTriangle.pdf');
print('-dsvg', 'Fig1_SoilTriangle.svg');

% Figure 2: Enhanced Class Distribution Bar Chart
figure('Position', [100 100 900 600], 'Name', 'Texture Class Distribution');
bar_h = bar(class_counts, 'BarWidth', 0.7);
set(bar_h, 'FaceColor', color_scheme(1,:), 'EdgeColor', 'k', 'LineWidth', 1.5);
xticklabels(unique_textures);
xtickangle(45);
title('Distribution of Soil Texture Classes', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('Number of Samples', 'FontSize', 14);
xlabel('Texture Class', 'FontSize', 14);
grid on;
set(gca, 'FontSize', 12, 'LineWidth', 1.5);

% Add value labels on top of bars
for i = 1:length(class_counts)
    text(i, class_counts(i) + max(class_counts)*0.03, num2str(class_counts(i)), ...
        'HorizontalAlignment', 'center', ...
        'VerticalAlignment', 'bottom', ...
        'FontSize', 12, 'FontWeight', 'bold');
end

% Save in multiple formats for publication
saveas(gcf, 'Fig2_ClassDistribution.fig');
saveas(gcf, 'Fig2_ClassDistribution.png');
print('-dpdf', '-r300', 'Fig2_ClassDistribution.pdf');
print('-dsvg', 'Fig2_ClassDistribution.svg');

% Figure 3: Enhanced Box Plots of soil components
figure('Position', [100 100 900 600], 'Name', 'Component Distribution');
boxplot_h = boxplot([sand, silt, clay], 'Labels', {'Sand', 'Silt', 'Clay'}, 'Width', 0.7);
title('Distribution of Soil Components', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('Percentage (%)', 'FontSize', 14);
grid on;

% Customize boxplot colors
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);

% Save in multiple formats for publication
saveas(gcf, 'Fig3_BoxPlots.fig');
saveas(gcf, 'Fig3_BoxPlots.png');
print('-dpdf', '-r300', 'Fig3_BoxPlots.pdf');
print('-dsvg', 'Fig3_BoxPlots.svg');

% Figure 4: Enhanced Ternary density plot
figure('Position', [100 100 900 800], 'Name', 'Soil Texture Density');
plotTernaryDensity(sand, silt, clay);
title('Soil Texture Density Distribution', 'FontSize', 16, 'FontWeight', 'bold');
set(gca, 'FontSize', 12);

% Save in multiple formats for publication
saveas(gcf, 'Fig4_DensityPlot.fig');
saveas(gcf, 'Fig4_DensityPlot.png');
print('-dpdf', '-r300', 'Fig4_DensityPlot.pdf');
print('-dsvg', 'Fig4_DensityPlot.svg');

%% 2. ADDITIONAL SOIL PROPERTIES ANALYSIS

% Figure 5: Enhanced pH distribution by texture class
figure('Position', [100 100 1000 600], 'Name', 'pH Distribution');
boxplot(ph, textures, 'LabelOrientation', 'inline', 'Width', 0.7);
title('pH Distribution by Soil Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('pH', 'FontSize', 14);
grid on;
xtickangle(45);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);

% Add horizontal line at neutral pH = 7
hold on;
plot(xlim, [7 7], 'k--', 'LineWidth', 1.5);
text(length(unique_textures)*0.9, 7.1, 'Neutral pH', 'FontSize', 12);
hold off;

% Save in multiple formats for publication
saveas(gcf, 'Fig5_pH_Distribution.fig');
saveas(gcf, 'Fig5_pH_Distribution.png');
print('-dpdf', '-r300', 'Fig5_pH_Distribution.pdf');
print('-dsvg', 'Fig5_pH_Distribution.svg');

% Figure 6: Enhanced EC distribution by texture class
figure('Position', [100 100 1000 600], 'Name', 'EC Distribution');
boxplot(ec, textures, 'LabelOrientation', 'inline', 'Width', 0.7);
title('Electrical Conductivity Distribution by Soil Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('EC (mS)', 'FontSize', 14);
grid on;
xtickangle(45);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);

% Add horizontal line at critical EC = 4 mS (above which indicates salinity issues)
hold on;
plot(xlim, [4 4], 'k--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 4.5, 'Salinity Threshold', 'FontSize', 12);
hold off;

% Save in multiple formats for publication
saveas(gcf, 'Fig6_EC_Distribution.fig');
saveas(gcf, 'Fig6_EC_Distribution.png');
print('-dpdf', '-r300', 'Fig6_EC_Distribution.pdf');
print('-dsvg', 'Fig6_EC_Distribution.svg');

% Figure 7: Enhanced Organic Matter distribution by texture class
figure('Position', [100 100 1000 600], 'Name', 'OM Distribution');
boxplot(om, textures, 'LabelOrientation', 'inline', 'Width', 0.7);
title('Organic Matter Distribution by Soil Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('Organic Matter (%)', 'FontSize', 14);
grid on;
xtickangle(45);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);

% Add horizontal lines at critical OM values
hold on;
plot(xlim, [0.5 0.5], 'r--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 0.55, 'Very Low OM', 'FontSize', 12, 'Color', 'r');
plot(xlim, [2 2], 'g--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 2.05, 'Ideal OM', 'FontSize', 12, 'Color', 'g');
hold off;

% Save in multiple formats for publication
saveas(gcf, 'Fig7_OM_Distribution.fig');
saveas(gcf, 'Fig7_OM_Distribution.png');
print('-dpdf', '-r300', 'Fig7_OM_Distribution.pdf');
print('-dsvg', 'Fig7_OM_Distribution.svg');

% Figure 8: Enhanced CaCO3 distribution by texture class
figure('Position', [100 100 1000 600], 'Name', 'CaCO3 Distribution');
boxplot(caco3, textures, 'LabelOrientation', 'inline', 'Width', 0.7);
title('CaCO₃ Distribution by Soil Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('CaCO₃ (%)', 'FontSize', 14);
grid on;
xtickangle(45);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);

% Save in multiple formats for publication
saveas(gcf, 'Fig8_CaCO3_Distribution.fig');
saveas(gcf, 'Fig8_CaCO3_Distribution.png');
print('-dpdf', '-r300', 'Fig8_CaCO3_Distribution.pdf');
print('-dsvg', 'Fig8_CaCO3_Distribution.svg');

% Figure 9: Enhanced SAR distribution by texture class
figure('Position', [100 100 1000 600], 'Name', 'SAR Distribution');
boxplot(sar, textures, 'LabelOrientation', 'inline', 'Width', 0.7);
title('Sodium Adsorption Ratio Distribution by Soil Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('SAR', 'FontSize', 14);
grid on;
xtickangle(45);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);

% Add horizontal line at critical SAR values
hold on;
plot(xlim, [13 13], 'y--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 13.5, 'Moderate Sodicity', 'FontSize', 12, 'Color', [0.8 0.6 0]);
plot(xlim, [26 26], 'r--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 26.5, 'Severe Sodicity', 'FontSize', 12, 'Color', 'r');
hold off;

% Save in multiple formats for publication
saveas(gcf, 'Fig9_SAR_Distribution.fig');
saveas(gcf, 'Fig9_SAR_Distribution.png');
print('-dpdf', '-r300', 'Fig9_SAR_Distribution.pdf');
print('-dsvg', 'Fig9_SAR_Distribution.svg');

% Figure 10: Enhanced CEC distribution by texture class
figure('Position', [100 100 1000 600], 'Name', 'CEC Distribution');
boxplot(cec, textures, 'LabelOrientation', 'inline', 'Width', 0.7);
title('Cation Exchange Capacity Distribution by Soil Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('CEC (cmol/kg)', 'FontSize', 14);
grid on;
xtickangle(45);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);

% Add horizontal lines at CEC threshold values
hold on;
plot(xlim, [5 5], 'r--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 5.5, 'Low Fertility', 'FontSize', 12, 'Color', 'r');
plot(xlim, [20 20], 'g--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 20.5, 'High Fertility', 'FontSize', 12, 'Color', 'g');
hold off;

% Save in multiple formats for publication
saveas(gcf, 'Fig10_CEC_Distribution.fig');
saveas(gcf, 'Fig10_CEC_Distribution.png');
print('-dpdf', '-r300', 'Fig10_CEC_Distribution.pdf');
print('-dsvg', 'Fig10_CEC_Distribution.svg');

% Figure 11: Enhanced ESP distribution by texture class
figure('Position', [100 100 1000 600], 'Name', 'ESP Distribution');
boxplot(esp, textures, 'LabelOrientation', 'inline', 'Width', 0.7);
title('Exchangeable Sodium Percentage Distribution by Soil Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('ESP (%)', 'FontSize', 14);
grid on;
xtickangle(45);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca,'type','line'), 'LineWidth', 1.5);
set(findobj(gca,'type','line','tag','Median'), 'Color', 'r', 'LineWidth', 2.5);
set(findobj(gca,'type','line','tag','Outliers'), 'Marker', 'o', 'MarkerEdgeColor', 'r', 'MarkerSize', 8);

% Add horizontal line at critical ESP value (15% is threshold for sodic soil)
hold on;
plot(xlim, [15 15], 'r--', 'LineWidth', 1.5);
text(length(unique_textures)*0.85, 15.5, 'Sodic Soil Threshold', 'FontSize', 12, 'Color', 'r');
hold off;

% Save in multiple formats for publication
saveas(gcf, 'Fig11_ESP_Distribution.fig');
saveas(gcf, 'Fig11_ESP_Distribution.png');
print('-dpdf', '-r300', 'Fig11_ESP_Distribution.pdf');
print('-dsvg', 'Fig11_ESP_Distribution.svg');

% Figure 12: Enhanced Correlation matrix of soil properties with improved heatmap
figure('Position', [100 100 1000 800], 'Name', 'Property Correlations');
soil_props = [clay, silt, sand, caco3, ph, ec, om, sar, cec, esp];
correlation_matrix = corrcoef(soil_props);
h = heatmap(col_names, col_names, correlation_matrix, 'Colormap', jet, 'ColorLimits', [-1 1]);
h.Title = 'Correlation Matrix of Soil Properties';
h.FontSize = 14;
h.CellLabelFormat = '%.2f';  % Show correlation values with 2 decimal places

% Save in multiple formats for publication
saveas(gcf, 'Fig12_CorrelationMatrix.fig');
saveas(gcf, 'Fig12_CorrelationMatrix.png');
print('-dpdf', '-r300', 'Fig12_CorrelationMatrix.pdf');
print('-dsvg', 'Fig12_CorrelationMatrix.svg');

%% 3. MULTIVARIATE ANALYSIS

% Figure 13: Enhanced Principal Component Analysis of Soil Properties
% Standardize the data using z-score normalization
soil_props = [clay, silt, sand, caco3, ph, ec, om, sar, cec, esp];
standardized_data = zscore(soil_props);

% Perform Principal Component Analysis
[coeff, score, latent, ~, explained] = pca(standardized_data);

% Input validation
if isempty(soil_props) || any(isnan(soil_props(:)))
    error('Soil properties data contains empty or NaN values');
end
if isempty(textures)
    error('Textures variable is empty');
end

% Create figure with colored background
figure('Position', [100 100 1000 800], ...
       'Name', 'Enhanced PCA Analysis of Soil Properties', ...
       'Color', [0.98 0.98 0.99], ...    % Very light blue-gray
       'NumberTitle', 'off');

% Define a vibrant color scheme for texture classes (up to 8 classes)
colors = [0.0000 0.4470 0.7410;  % Blue
          0.8500 0.3250 0.0980;  % Orange
          0.4660 0.6740 0.1880;  % Green
          0.6350 0.0780 0.1840;  % Red
          0.4940 0.1840 0.5560;  % Purple
          0.9290 0.6940 0.1250;  % Yellow
          0.3010 0.7450 0.9330;  % Cyan
          0.6900 0.1880 0.3760]; % Magenta

% Create scatter plot with explicit colors and filled markers
scatter_h = gscatter(score(:,1), score(:,2), textures, colors, 'o', 12, 'filled');

% Enhance scatter properties
if ~isempty(scatter_h) && all(ishandle(scatter_h))
    for i = 1:length(scatter_h)
        try
            set(scatter_h(i), ...
                'MarkerEdgeColor', [0.2 0.2 0.2], ...  % Dark gray edges
                'LineWidth', 1, ...                    % Thinner edges
                'MarkerFaceAlpha', 0.85);              % Slightly more opaque
        catch ME
            warning('Error setting properties for scatter object %d: %s', i, ME.message);
        end
    end
end

% Customize axes labels with vibrant colors
xlabel(['PC1 (' num2str(explained(1), '%.1f') '% variance)'], ...
       'FontSize', 14, ...
       'FontWeight', 'bold', ...
       'Color', [0.8500 0.3250 0.0980]);    % Orange

ylabel(['PC2 (' num2str(explained(2), '%.1f') '% variance)'], ...
       'FontSize', 14, ...
       'FontWeight', 'bold', ...
       'Color', [0.4660 0.6740 0.1880]);    % Green

% Add enhanced colored title
title('Enhanced PCA of Soil Properties by Texture Class', ...
      'FontSize', 16, ...
      'FontWeight', 'bold', ...
      'FontName', 'Arial', ...
      'Color', [0.6350 0.0780 0.1840]);    % Red

% Customize grid and axes properties
grid on;
set(gca, ...
    'FontSize', 12, ...
    'LineWidth', 1.5, ...
    'Box', 'on', ...
    'GridLineStyle', '-', ...
    'GridAlpha', 0.2, ...
    'GridColor', [0.4 0.4 0.4], ...        % Medium gray grid
    'XColor', [0.8500 0.3250 0.0980], ...  % Orange x-axis
    'YColor', [0.4660 0.6740 0.1880]);     % Green y-axis

% Enhanced colored legend
if length(unique(textures)) > 1
    lgd = legend('Location', 'best', ...
           'FontSize', 12, ...
           'Box', 'on', ...
           'EdgeColor', [0.3 0.3 0.3], ...       % Gray edge
           'TextColor', [0.0000 0.4470 0.7410]); % Blue text
    set(lgd, 'Color', [0.95 0.95 0.95]);         % Light gray background
else
    warning('Only one texture class detected');
end

% Add colored text annotation
annotation('textbox', [0.15 0.85 0.3 0.1], ...
           'String', 'Soil Properties PCA Analysis', ...
           'FontSize', 10, ...
           'EdgeColor', [0.4940 0.1840 0.5560], ...  % Purple edge
           'LineWidth', 1, ...
           'BackgroundColor', [1 1 1 0.9], ...
           'Color', [0.4940 0.1840 0.5560]);        % Purple text

% Save in multiple formats with high quality
try
    saveas(gcf, 'Fig13_PCA.fig');
    saveas(gcf, 'Fig13_PCA.png', 'Resolution', 300);
    print('-dpdf', '-r300', 'Fig13_PCA.pdf');
    print('-dsvg', '-r300', 'Fig13_PCA.svg');
catch ME
    warning('Error saving figures: %s', ME.message);
end
% Figure 14: Enhanced Loading plot for PCA
figure('Position', [100 100 1000 800], 'Name', 'PCA Loadings');
biplot(coeff(:,1:2), 'Scores', score(:,1:2), 'VarLabels', col_names, 'MarkerSize', 12);
title('PCA Loading Plot', 'FontSize', 16, 'FontWeight', 'bold');
set(gca, 'FontSize', 12, 'LineWidth', 1.5);
set(findobj(gca, 'Type', 'text'), 'FontWeight', 'bold', 'FontSize', 12);
set(findobj(gca, 'Type', 'line'), 'LineWidth', 1.5);
grid on;

% Save in multiple formats for publication
saveas(gcf, 'Fig14_PCA_Loadings.fig');
saveas(gcf, 'Fig14_PCA_Loadings.png');
print('-dpdf', '-r300', 'Fig14_PCA_Loadings.pdf');
print('-dsvg', 'Fig14_PCA_Loadings.svg');

%% 4. SOIL QUALITY ASSESSMENT

% Define soil quality criteria based on literature
% pH optimality (6.5-7.5 is ideal)
ph_score = zeros(size(ph));
ph_score(ph >= 6.5 & ph <= 7.5) = 3;  % Ideal
ph_score(ph > 7.5 & ph <= 8.5) = 2;   % Moderately alkaline
ph_score(ph > 8.5 | (ph >= 5.5 & ph < 6.5)) = 1;  % High alkaline or moderately acidic
ph_score(ph < 5.5) = 0;  % Highly acidic

% EC optimality (0-2 is ideal, >4 is problematic)
ec_score = zeros(size(ec));
ec_score(ec <= 2) = 3;  % Ideal
ec_score(ec > 2 & ec <= 4) = 2;  % Acceptable
ec_score(ec > 4 & ec <= 8) = 1;  % Problematic
ec_score(ec > 8) = 0;  % Severely limiting

% Organic Matter (>2% is ideal, <0.5% is poor)
om_score = zeros(size(om));
om_score(om >= 2) = 3;  % Ideal
om_score(om >= 1 & om < 2) = 2;  % Acceptable
om_score(om >= 0.5 & om < 1) = 1;  % Low
om_score(om < 0.5) = 0;  % Very low

% CEC (>20 is high fertility, <5 is low)
cec_score = zeros(size(cec));
cec_score(cec >= 20) = 3;  % High
cec_score(cec >= 10 & cec < 20) = 2;  % Medium
cec_score(cec >= 5 & cec < 10) = 1;  % Low
cec_score(cec < 5) = 0;  % Very low

% SAR (<13 is good, >26 is severe)
sar_score = zeros(size(sar));
sar_score(sar < 13) = 3;  % Good
sar_score(sar >= 13 & sar <= 20) = 2;  % Moderate
sar_score(sar > 20 & sar <= 26) = 1;  % High
sar_score(sar > 26) = 0;  % Severe

% Calculate overall soil quality index (weighted average)
% Weights based on relative importance
weights = [0.25, 0.20, 0.25, 0.15, 0.15];  % pH, EC, OM, CEC, SAR
soil_quality = (ph_score * weights(1) + ec_score * weights(2) + om_score * weights(3) + ...
                cec_score * weights(4) + sar_score * weights(5)) / sum(weights);

% Classify soil quality
quality_class = cell(size(soil_quality));
for i = 1:length(soil_quality)
    if soil_quality(i) >= 2.5
        quality_class{i} = 'High';
    elseif soil_quality(i) >= 1.5
        quality_class{i} = 'Medium';
    elseif soil_quality(i) >= 0.5
        quality_class{i} = 'Low';
    else
        quality_class{i} = 'Very Low';
    end
end

% Figure 15: Enhanced Soil Quality by Texture Class
quality_cat = categorical(quality_class);
[unique_quality, ~, iq] = unique(quality_cat);
quality_counts = zeros(length(unique_textures), length(unique_quality));

% Count quality classes for each texture
for i = 1:length(textures)
    texture_idx = find(unique_textures == textures(i));
    quality_idx = find(unique_quality == quality_cat(i));
    quality_counts(texture_idx, quality_idx) = quality_counts(texture_idx, quality_idx) + 1;
end

figure('Position', [100 100 1100 600], 'Name', 'Soil Quality by Texture');
bar_stack = bar(quality_counts, 'stacked', 'BarWidth', 0.7);

% Set different colors for quality classes using custom colormap
quality_colors = [
    0.8 0.2 0.2;  % Very Low - Red
    1.0 0.6 0.0;  % Low - Orange
    0.6 0.8 0.2;  % Medium - Light Green
    0.0 0.6 0.3;  % High - Dark Green
];

% Apply custom colors to each quality category
for i = 1:length(unique_quality)
    set(bar_stack(i), 'FaceColor', quality_colors(i,:), 'EdgeColor', 'k', 'LineWidth', 1);
end

xticklabels(unique_textures);
xtickangle(45);
legend(unique_quality, 'Location', 'eastoutside', 'FontSize', 12);
title('Soil Quality Distribution by Texture Class', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('Number of Samples', 'FontSize', 14);
xlabel('Texture Class', 'FontSize', 14);
grid on;
set(gca, 'FontSize', 12, 'LineWidth', 1.5);

% Add data labels on stacked bars
y_pos = zeros(length(unique_textures), 1);
for i = 1:length(unique_quality)
    for j = 1:length(unique_textures)
        if quality_counts(j, i) > 0
            y_pos(j) = y_pos(j) + quality_counts(j, i)/2;
            text(j, y_pos(j), num2str(quality_counts(j, i)), ...
                'HorizontalAlignment', 'center', ...
                'VerticalAlignment', 'middle', ...
                'Color', 'w', 'FontWeight', 'bold');
            y_pos(j) = y_pos(j) + quality_counts(j, i)/2;
        end
    end
end

% Save in multiple formats for publication
saveas(gcf, 'Fig15_SoilQuality.fig');
saveas(gcf, 'Fig15_SoilQuality.png');
print('-dpdf', '-r300', 'Fig15_SoilQuality.pdf');
print('-dsvg', 'Fig15_SoilQuality.svg');

% ESP optimality (<15% is good, >15% is problematic for most soils)
esp_score = zeros(size(esp));
esp_score(esp < 10) = 3;  % Excellent
esp_score(esp >= 10 & esp < 15) = 2;  % Good
esp_score(esp >= 15 & esp < 25) = 1;  % Problematic
esp_score(esp >= 25) = 0;  % Severely limiting

% Figure 16: Component contribution to soil quality score
figure('Position', [100 100 1000 600], 'Name', 'Quality Component Contribution');
quality_components = [mean(ph_score), mean(ec_score), mean(om_score), mean(cec_score), mean(sar_score), mean(esp_score)];
component_names = {'pH', 'EC', 'OM', 'CEC', 'SAR', 'ESP'};

% Create bar chart
bar_h = bar(quality_components, 'BarWidth', 0.6);
set(bar_h, 'FaceColor', color_scheme(3,:), 'EdgeColor', 'k', 'LineWidth', 1.5);

% Add error bars showing standard deviation
hold on;
quality_std = [std(ph_score), std(ec_score), std(om_score), std(cec_score), std(sar_score), std(esp_score)];
errorbar(1:length(quality_components), quality_components, quality_std, '.k', 'LineWidth', 1.5);
hold off;

% Add horizontal reference lines for quality thresholds
hold on;
plot([0.5, length(component_names)+0.5], [1, 1], 'r--', 'LineWidth', 1.2); % Poor-moderate threshold
plot([0.5, length(component_names)+0.5], [2, 2], 'g--', 'LineWidth', 1.2); % Moderate-good threshold
text(length(component_names)*0.95, 1.1, 'Poor', 'FontSize', 10, 'Color', 'r');
text(length(component_names)*0.95, 2.1, 'Good', 'FontSize', 10, 'Color', 'g');
hold off;

set(gca, 'XTick', 1:length(component_names), 'XTickLabel', component_names);
title('Contribution of Different Components to Soil Quality', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('Average Score (0-3 scale)', 'FontSize', 14);
xlabel('Soil Properties', 'FontSize', 14);
ylim([0 3.5]);
grid on;
set(gca, 'FontSize', 12, 'LineWidth', 1.5);

% Add value labels on top of bars
for i = 1:length(quality_components)
    text(i, quality_components(i) + 0.1, sprintf('%.2f', quality_components(i)), ...
        'HorizontalAlignment', 'center', ...
        'VerticalAlignment', 'bottom', ...
        'FontSize', 12, 'FontWeight', 'bold');
end

% Add subtitle to explain scale
text(length(component_names)/2, -0.3, '(0 = Poor, 1 = Fair, 2 = Good, 3 = Excellent)', ...
    'HorizontalAlignment', 'center', 'FontSize', 10);

% Save in multiple formats for publication
saveas(gcf, 'Fig16_QualityComponents.fig');
saveas(gcf, 'Fig16_QualityComponents.png');
print('-dpdf', '-r300', 'Fig16_QualityComponents.pdf');
print('-dsvg', 'Fig16_QualityComponents.svg');

%% 5. PRINT SUMMARY STATISTICS

fprintf('\nComprehensive Soil Analysis Summary:\n');
fprintf('===================================\n');
fprintf('Total number of samples: %d\n\n', length(sand));

fprintf('Soil Texture Class Distribution:\n');
fprintf('-------------------------------\n');
for i = 1:length(unique_textures)
    fprintf('%s: %d samples (%.1f%%)\n', ...
        char(unique_textures(i)), ...
        class_counts(i), ...
        class_counts(i)/length(sand)*100);
end

fprintf('\nSoil Property Statistics:\n');
fprintf('------------------------\n');
all_props = {'Clay', 'Silt', 'Sand', 'CaCO3', 'pH', 'EC', 'OM', 'SAR', 'CEC', 'ESP'};
for i = 1:length(all_props)
    fprintf('\n%s:\n', all_props{i});
    fprintf('  Mean ± SD: %.2f ± %.2f\n', mean(soil_props(:,i)), std(soil_props(:,i)));
    fprintf('  Range: %.2f - %.2f\n', min(soil_props(:,i)), max(soil_props(:,i)));
    fprintf('  Median: %.2f\n', median(soil_props(:,i)));
end

fprintf('\nSoil Quality Distribution:\n');
fprintf('------------------------\n');
for i = 1:length(unique_quality)
    fprintf('%s Quality: %d samples (%.1f%%)\n', ...
        char(unique_quality(i)), ...
        sum(quality_cat == unique_quality(i)), ...
        sum(quality_cat == unique_quality(i))/length(quality_cat)*100);
end

% Top 5 correlations between soil properties
[sorted_corr, corr_idx] = sort(abs(correlation_matrix(:)), 'descend');
[row_idx, col_idx] = ind2sub(size(correlation_matrix), corr_idx);
fprintf('\nTop 5 Correlations Between Soil Properties:\n');
fprintf('------------------------------------------\n');
corr_count = 0;
for i = 1:length(sorted_corr)
    if row_idx(i) ~= col_idx(i)  % Skip self-correlations
        fprintf('%s and %s: r = %.3f\n', all_props{row_idx(i)}, all_props{col_idx(i)}, correlation_matrix(row_idx(i), col_idx(i)));
        corr_count = corr_count + 1;
    end
    if corr_count >= 5
        break;
    end
end

% Save results to structure
results = struct();
results.clay = clay;
results.silt = silt;
results.sand = sand;
results.caco3 = caco3;
results.ph = ph;
results.ec = ec;
results.om = om;
results.sar = sar;
results.cec = cec;
results.esp = esp;
results.texture_classes = texture_classes;
results.soil_quality = soil_quality;
results.quality_class = quality_class;
results.class_counts = class_counts;
results.unique_textures = unique_textures;
results.correlation_matrix = correlation_matrix;
results.pca_explained = explained;
results.pca_loadings = coeff;

% Save summary statistics
results.summary_stats = struct();
for i = 1:length(all_props)
    results.summary_stats.(lower(all_props{i})) = struct(...
        'mean', mean(soil_props(:,i)), ...
        'std', std(soil_props(:,i)), ...
        'median', median(soil_props(:,i)), ...
        'min', min(soil_props(:,i)), ...
        'max', max(soil_props(:,i)));
end

save('comprehensive_soil_analysis.mat', '-struct', 'results');

%% HELPER FUNCTIONS

function class = determineTextureClass(sand, silt, clay)
    % Determine the USDA soil texture class based on sand, silt, and clay percentages
    
    if clay >= 40
        class = 'Clay';
    elseif sand >= 85
        class = 'Sand';
    elseif silt >= 80
        class = 'Silt';
    elseif clay >= 27 && clay < 40 && sand >= 20 && sand < 45
        class = 'Clay Loam';
    elseif clay >= 27 && clay < 40 && sand < 20
        class = 'Silty Clay Loam';
    elseif clay >= 35 && sand >= 45
        class = 'Sandy Clay';
    elseif clay >= 20 && clay < 35 && silt < 28 && sand >= 45
        class = 'Sandy Clay Loam';
    elseif clay < 27 && silt >= 50 && sand < 50
        class = 'Silt Loam';
    elseif clay >= 7 && clay < 27 && silt >= 28 && silt < 50 && sand < 52
        class = 'Loam';
    elseif clay < 20 && silt < 50 && sand >= 50 && sand <= 85
        class = 'Sandy Loam';
    else
        class = 'Loam';
    end
end

function plotSoilTriangleWithBoundaries(sand, silt, clay, textures, color_scheme)
    % Create an enhanced soil texture triangle with USDA classification boundaries
    
    % Create base triangle
    plot([0 100 50 0], [0 0 86.6 0], 'k-', 'LineWidth', 2);
    hold on;
    grid on;
    
    % Plot USDA classification boundaries with dashed lines
    % Add main division lines
    plot([0 20], [0 34.6], 'k--', 'LineWidth', 1.2);  % 20% sand
    plot([0 50], [0 86.6], 'k--', 'LineWidth', 1.2);  % 50% sand
    plot([80 40], [0 69.28], 'k--', 'LineWidth', 1.2);  % 20% clay
    plot([45 22.5], [0 38.97], 'k--', 'LineWidth', 1.2);  % 27% clay
    plot([45 72.5], [0 38.97], 'k--', 'LineWidth', 1.2);  % 27% clay
    plot([20 80], [34.6 0], 'k--', 'LineWidth', 1.2);  % 20% silt
    plot([50 100], [86.6 0], 'k--', 'LineWidth', 1.2);  % 50% silt
    
    % Convert to ternary coordinates
    x = 100 - clay - (silt/2);
    y = silt * 0.866;
    
    % Plot points with different colors for each class
    unique_classes = categories(textures);
    
    % If color_scheme not provided, use default colormap
    if nargin < 5
        colors = lines(length(unique_classes));
    else
        colors = color_scheme(1:min(length(unique_classes), size(color_scheme, 1)), :);
        % If more classes than provided colors, append default colors
        if length(unique_classes) > size(color_scheme, 1)
            additional_colors = lines(length(unique_classes) - size(color_scheme, 1));
            colors = [colors; additional_colors];
        end
    end
    
    % Plot each texture class with distinct colors and transparency
    for i = 1:length(unique_classes)
        class_idx = textures == unique_classes{i};
        scatter(x(class_idx), y(class_idx), 80, colors(i,:), 'filled', ...
            'MarkerFaceAlpha', 0.7, 'MarkerEdgeColor', 'k', 'LineWidth', 0.5, ...
            'DisplayName', char(unique_classes{i}));
    end
    
    % Add enhanced legend with border and background
    leg = legend('Location', 'eastoutside', 'FontSize', 12);
    leg.BoxFace.ColorType = 'truecoloralpha';
    leg.BoxFace.ColorData = uint8([255 255 255 200]');
    
    % Labels with improved visibility
    text(0, -5, 'Clay', 'HorizontalAlignment', 'center', 'FontSize', 12, 'FontWeight', 'bold');
    text(100, -5, 'Sand', 'HorizontalAlignment', 'center', 'FontSize', 12, 'FontWeight', 'bold');
    text(50, 90, 'Silt', 'HorizontalAlignment', 'center', 'FontSize', 12, 'FontWeight', 'bold');
    
    % Add texture class labels in appropriate positions with background
    % for better visibility
    addTextWithBackground(25, 75, 'Silty Clay', 10);
    addTextWithBackground(75, 75, 'Sandy Clay', 10);
    addTextWithBackground(50, 60, 'Clay Loam', 10);
    addTextWithBackground(30, 40, 'Silty Clay Loam', 10);
    addTextWithBackground(70, 40, 'Sandy Clay Loam', 10);
    addTextWithBackground(50, 25, 'Loam', 10);
    addTextWithBackground(25, 15, 'Silt Loam', 10);
    addTextWithBackground(75, 15, 'Sandy Loam', 10);
    addTextWithBackground(90, 5, 'Sand', 10);
    
    axis equal;
    axis([0 100 0 90]);
    box on;
end

function addTextWithBackground(x, y, str, fontsize)
    % Helper function to add text with semi-transparent background
    % for better visibility on the soil triangle
    
    % Create background patch
    text_obj = text(x, y, str, 'FontSize', fontsize);
    ext = text_obj.Extent;
    
    % Create background rectangle
    p = patch([ext(1), ext(1)+ext(3), ext(1)+ext(3), ext(1)], ...
              [ext(2), ext(2), ext(2)+ext(4), ext(2)+ext(4)], ...
              'w', 'FaceAlpha', 0.7, 'EdgeColor', 'none');
    
    % Bring text to front
    uistack(text_obj, 'top');
end

function plotTernaryDensity(sand, silt, clay)
    % Create enhanced ternary density plot with improved visualization
    
    % Convert to ternary coordinates
    x = 100 - clay - (silt/2);
    y = silt * 0.866;
    
    % Create density estimation with improved resolution
    [bandwidth, density, X, Y] = kde2d([x y], 100, [0 0], [100 90]);
    
    % Plot density with improved colormap
    surf(X, Y, density);
    view(2);
    shading interp;
    
    % Add colorbar with title
    c = colorbar;
    c.Label.String = 'Sample Density';
    c.Label.FontSize = 12;
    c.Label.FontWeight = 'bold';
    
    % Custom colormap for better visualization
    colormap(flipud(hot)); % Use reverse hot colormap for better visibility
    
    % Add triangle outline
    hold on;
    plot3([0 100 50 0], [0 0 86.6 0], [max(density(:))*1.1 max(density(:))*1.1 max(density(:))*1.1 max(density(:))*1.1], 'k-', 'LineWidth', 2);
    
    % Add USDA classification boundaries (in 3D)
    maxZ = max(density(:))*1.1;
    plot3([0 20], [0 34.6], [maxZ maxZ], 'k--', 'LineWidth', 1.2);  % 20% sand
    plot3([0 50], [0 86.6], [maxZ maxZ], 'k--', 'LineWidth', 1.2);  % 50% sand
    plot3([80 40], [0 69.28], [maxZ maxZ], 'k--', 'LineWidth', 1.2);  % 20% clay
    plot3([45 22.5], [0 38.97], [maxZ maxZ], 'k--', 'LineWidth', 1.2);  % 27% clay
    plot3([45 72.5], [0 38.97], [maxZ maxZ], 'k--', 'LineWidth', 1.2);  % 27% clay
    plot3([20 80], [34.6 0], [maxZ maxZ], 'k--', 'LineWidth', 1.2);  % 20% silt
    plot3([50 100], [86.6 0], [maxZ maxZ], 'k--', 'LineWidth', 1.2);  % 50% silt
    
    % Enhanced labels with better visibility
    text(0, -5, 'Clay', 'HorizontalAlignment', 'center', 'FontSize', 12, 'FontWeight', 'bold');
    text(100, -5, 'Sand', 'HorizontalAlignment', 'center', 'FontSize', 12, 'FontWeight', 'bold');
    text(50, 90, 'Silt', 'HorizontalAlignment', 'center', 'FontSize', 12, 'FontWeight', 'bold');
    
    axis equal;
    axis([0 100 0 90]);
    box on;
end

function [bandwidth, density, X, Y] = kde2d(data, n, MIN_XY, MAX_XY)
    % Improved kernel density estimation in 2D with better edge handling
    
    n = n(1);
    if nargin < 3
        MIN_XY = [min(data(:,1)) min(data(:,2))];
        MAX_XY = [max(data(:,1)) max(data(:,2))];
    end
    
    % Add padding to ensure density doesn't drop artificially at edges
    MAX_XY = MAX_XY + 0.1 * (MAX_XY - MIN_XY);
    MIN_XY = MIN_XY - 0.1 * (MAX_XY - MIN_XY);
    
    % Calculate optimal bandwidth using Silverman's rule of thumb
    N = size(data, 1);
    std_data = std(data);
    h = std_data .* (4/(N*(2+size(data,2))))^(1/(4+size(data,2)));
    
    % Ensure reasonable minimum bandwidth
    bandwidth = max(h, [1 1] .* sqrt(4/length(data)) .* (MAX_XY-MIN_XY));
    
    % Create mesh with improved resolution
    [X,Y] = meshgrid(linspace(MIN_XY(1),MAX_XY(1),n), linspace(MIN_XY(2),MAX_XY(2),n)');
    
    % Calculate density with vectorization for improved performance
    density = zeros(size(X));
    for i = 1:size(data,1)
        Z = exp(-0.5*((X-data(i,1))/bandwidth(1)).^2 - 0.5*((Y-data(i,2))/bandwidth(2)).^2);
        density = density + Z;
    end
    density = density / (2*pi*prod(bandwidth)*size(data,1));
    
    % Trim density that falls outside the triangular region
    mask = (X + Y/0.866 > 100) | (Y < 0) | (X < 0);
    density(mask) = NaN;
end