% Code to plot simulation results from SwitchedCapacitorBalancingExample
%% Plot Description:
%
% This plot shows the cell SOC values.

% Copyright 2023 The MathWorks, Inc.

% Generate simulation results if they don't exist
if ~exist('SwitchedCapacitorBalancingSimlog', 'var') || ...
        get_param('SwitchedCapacitorBalancing','RTWModifiedTimeStamp') == double(simscape.logging.timestamp(SwitchedCapacitorBalancingSimlog)) 
    sim('SwitchedCapacitorBalancing')
    % Model StopFcn callback adds a timestamp to the Simscape simulation data log
end

% Reuse figure if it exists, else create new figure
if ~exist('h1_SwitchedCapacitorBalancing', 'var') || ...
        ~isgraphics(h1_SwitchedCapacitorBalancing, 'figure')
    h1_SwitchedCapacitorBalancing = figure('Name', 'SwitchedCapacitorBalancing');
end
figure(h1_SwitchedCapacitorBalancing)
clf(h1_SwitchedCapacitorBalancing)

% Get simulation results
simlog_SOC1 = SwitchedCapacitorBalancingLogsout.get('soc1');
simlog_SOC2 = SwitchedCapacitorBalancingLogsout.get('soc2');

% Plot results
plot(simlog_SOC1.Values.Time/3600, simlog_SOC1.Values.Data(:)*100, 'LineWidth', 1)
hold on
plot(simlog_SOC2.Values.Time/3600, simlog_SOC2.Values.Data(:)*100, 'LineWidth', 1)
hold off
grid on
title('State of Charge')
ylabel('SOC (%)')
xlabel('Time (hours)')
legend({'Cell 1','Cell 2'},'Location','Best');

% Remove temporary variables
clear simlog_SOC1 simlog_SOC2