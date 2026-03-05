

% Load NACA 0010 data
fileID = fopen('NACA_0010_coef_rectangular.csv', 'r');
%fileID = fopen('E387_coef_rectangular.csv', 'r');

% Read Re values
fgetl(fileID);  % Skip comment
Re_line = fgetl(fileID);
%% 
aerodata.Re = str2num(Re_line);

% Read Alpha values
fgetl(fileID);
fgetl(fileID);  % Skip comment
aerodata.alpha = zeros(300, 1);
for i = 1:300
    aerodata.alpha(i) = str2double(fgetl(fileID));
end

% Read CL matrix
fgetl(fileID);
fgetl(fileID);  % Skip comment
aerodata.CL = zeros(300, length(aerodata.Re));
for i = 1:300
    aerodata.CL(i, :) = str2num(fgetl(fileID));
end

% Read CD matrix
fgetl(fileID);
fgetl(fileID);  % Skip comment
aerodata.CD = zeros(300, length(aerodata.Re));
for i = 1:300
    aerodata.CD(i, :) = str2num(fgetl(fileID));
end

% Read Cm matrix
fgetl(fileID);
fgetl(fileID);  % Skip comment
aerodata.Cm = zeros(300, length(aerodata.Re));
for i = 1:300
    aerodata.Cm(i, :) = str2num(fgetl(fileID));
end

% Read Cp matrix
fgetl(fileID);
fgetl(fileID);  % Skip comment
aerodata.Cp = zeros(300, length(aerodata.Re));
for i = 1:300
    aerodata.Cp(i, :) = str2num(fgetl(fileID));
end

fclose(fileID);
assignin('base', 'aerodata', aerodata);

