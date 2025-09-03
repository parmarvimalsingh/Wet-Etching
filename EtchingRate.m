% Wet Etching Rate Simulation
% Project: Model etching depth of SiO₂ with HF

% Parameters
k0 = 1e6;          % Pre-exponential factor (nm/min)
n = 1;             % Reaction order
Ea = 0.5;          % Activation energy (eV)
k = 8.617e-5;      % Boltzmann constant (eV/K)
T = [300, 325, 350]; % Temperatures (K)
C = [0.1, 0.5, 1];  % Concentrations (mol/L)
t_max = 10;        % Max time (min)
dt = 0.1;          % Time step (min)
t = 0:dt:t_max;

% Initialize depth array
depth = zeros(length(t), length(C), length(T));

% Calculate etching rate and depth for each condition
for i = 1:length(C)
    for j = 1:length(T)
        R = k0 * C(i)^n * exp(-Ea / (k * T(j))); % Etch rate (nm/min)
        depth(:, i, j) = R * t; % Depth = rate * time
    end
end

% Plotting
figure;
for i = 1:length(C)
    for j = 1:length(T)
        subplot(length(C), length(T), (i-1)*length(T) + j);
        plot(t, squeeze(depth(:, i, j)), 'b-', 'LineWidth', 2);
        xlabel('Time (min)');
        ylabel('Depth (nm)');
        title(['C = ', num2str(C(i)), ' mol/L, T = ', num2str(T(j)), ' K']);
        grid on;
        ylim([0, max(max(max(depth))) * 1.1]);
    end
end
set(gcf, 'Position', [100, 100, 800, 600]);