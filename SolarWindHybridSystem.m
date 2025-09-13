clc;
clear all;
% Script to create Solar-Wind Hybrid Energy System Simulink model

modelName = 'SolarWindHybridSystem';
if bdIsLoaded(modelName)
    close_system(modelName, 0);
end
new_system(modelName);
open_system(modelName);

%% Time vector and input data
t = (0:1:24)';  % 24 hours

% Sample input signals
irradiance = [0 0 0 0 50 150 300 500 600 800 900 1000 900 800 600 400 200 100 50 20 0 0 0 0 0]';
wind_speed = [3 3 3.5 3.5 4 4 5 6 7 8 10 11 12 12 11 10 9 7 6 5 4 4 3.5 3 3]';

% Create variables in workspace
assignin('base','irradiance',[t irradiance]);
assignin('base','wind_speed',[t wind_speed]);

%% Add Irradiance Source
add_block('simulink/Sources/From Workspace', [modelName '/Irradiance'], ...
    'VariableName','irradiance','Position',[30 50 130 80]);

%% Add Wind Speed Source
add_block('simulink/Sources/From Workspace', [modelName '/WindSpeed'], ...
    'VariableName','wind_speed','Position',[30 150 130 180]);

%% Solar Power Calculation
% Gain: Panel Area * Efficiency
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/SolarGain'], ...
    'Gain','1.5*0.18','Position',[160 50 210 80]);
add_block('simulink/Math Operations/Product', [modelName '/SolarProduct'], ...
    'Inputs','','Position',[240 50 270 80]);

%% Wind Power Calculation
% V^3 using Fcn block instead of Math Function
add_block('simulink/User-Defined Functions/Fcn', [modelName '/WindCubed'], ...
    'Expr','u^3','Position',[160 150 210 180]);

% Gain: 0.5 * rho * A * Cp
add_block('simulink/Commonly Used Blocks/Gain', [modelName '/WindGain'], ...
    'Gain','0.5*1.225*10*0.4','Position',[240 150 300 180]);
add_block('simulink/Math Operations/Product', [modelName '/WindProduct'], ...
    'Inputs','','Position',[330 150 370 180]);

%% Total Power Calculation
add_block('simulink/Math Operations/Sum', [modelName '/TotalPower'], ...
    'Inputs','++','Position',[400 100 430 130]);

%% Load
add_block('simulink/Sources/Constant', [modelName '/Load'], ...
    'Value','1500','Position',[300 250 350 280]);

%% Net Power = Total - Load
add_block('simulink/Math Operations/Sum', [modelName '/NetPower'], ...
    'Inputs','+-','Position',[460 150 490 180]);

%% Scopes
add_block('simulink/Sinks/Scope', [modelName '/Scope'], ...
    'Position',[520 100 550 160]);

%% Connections
add_line(modelName, 'Irradiance/1', 'SolarGain/1');
add_line(modelName, 'SolarGain/1', 'SolarProduct/1');
add_line(modelName, 'SolarProduct/1', 'TotalPower/1');

add_line(modelName, 'WindSpeed/1', 'WindCubed/1');
add_line(modelName, 'WindCubed/1', 'WindGain/1');
add_line(modelName, 'WindGain/1', 'WindProduct/1');
add_line(modelName, 'WindProduct/1', 'TotalPower/2');

add_line(modelName, 'TotalPower/1', 'NetPower/1');
add_line(modelName, 'Load/1', 'NetPower/2');

add_line(modelName, 'NetPower/1', 'Scope/1');

%% Save and open model
save_system(modelName);
open_system(modelName);
