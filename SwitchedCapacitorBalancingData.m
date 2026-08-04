%% Parameters for Balance Battery Cells with Switched Capacitor Method Example
% 
% This example shows how to balance a battery with two cells connected in 
% series by using the switched capacitor (SC) strategy for active cell 
% balancing. For shuttling the energy between the battery cells, this 
% method uses capacitors as external energy storage elements. To balance 
% N cells, the SC method requires N-1 capacitors and 2*N bidirectional 
% switches. The control strategy has two states only and can work in both 
% charging and discharging modes. The initial state of charge (SOC) for 
% the two cells is equal to 0.7 and 0.75, respectively. To generate more 
% detailed battery packs, use the objects and functions in the Battery 
% Pack Model Builder.

% Copyright 2023 The MathWorks, Inc.

%% System Parameters
SOC_vec = [0, .1, .25, .5, .75, .9, 1]; % Vector of state-of-charge values, SOC
T_vec   = [278, 293, 313];              % Vector of temperatures, T, (K)
AH      = 27;                           % Cell capacity, AH, (A*hr) 
initialSOC1 = 0.7;                      % Cell 1 initial SOC
initialSOC2 = 0.75;                     % Cell 2 initial SOC
V0_mat  = [3.49, 3.5, 3.51; 3.55, 3.57, 3.56; 3.62, 3.63, 3.64;...
    3.71, 3.71, 3.72; 3.91, 3.93, 3.94; 4.07, 4.08, 4.08;...
    4.19, 4.19, 4.19];                          % Open-circuit voltage, V0(SOC,T), (V)
R0_mat  = [.0117, .0085, .009; .011, .0085, .009;...
    .0114, .0087, .0092; .0107, .0082, .0088; .0107, .0083, .0091;...
    .0113, .0085, .0089; .0116, .0085, .0089];  % Terminal resistance, R0(SOC,T), (ohm)

R1_mat  = [.0109, .0029, .0013; .0069, .0024, .0012;...
    .0047, .0026, .0013; .0034, .0016, .001; .0033, .0023, .0014;...
    .0033, .0018, .0011; .0028, .0017, .0011];  % First polarization resistance, R1(SOC,T), (ohm)
tau1_mat = [20, 36, 39; 31, 45, 39; 109, 105, 61;...
    36, 29, 26; 59, 77, 67; 40, 33, 29; 25, 39, 33]; % First time constant, tau1(SOC,T), (s)

%% Balancing Parameters
vMax         = 4.1;     % Maximum cell voltage
Tper         = 6e-3;    % PWM period (s)