clc; clear; close all;

% =========================================================================
% --- System Parameters (Task 3: WiFi IEEE 802.11n) ---
% =========================================================================
Pt_dBm  = 0;                        % Transmitted power: 1 mW = 0 dBm
Gt_dBi  = 3;                        % Transmitter antenna gain: 3 dBi
Gr_dBi  = 0;                        % Receiver antenna (isotropic): 0 dBi
L       = 1.6;                      % System losses
d0      = 1;                        % Reference distance: 1 m
n       = 2.5;                      % Path loss exponent
d       = 1:10000;                  % Distance: 1 to 10,000 m

% Frequencies
f1 = 2.4e9;                         % 2.4 GHz
f2 = 5.0e9;                         % 5.0 GHz

% Shadowing standard deviations
sigma_on  = 2;                      % sigma = 2 dB (with shadowing)
sigma_off = 0;                      % sigma = 0 dB (no shadowing = smooth envelope)

% =========================================================================
% --- Run Log-Distance Model (reuses FriisModel.m internally) ---
% =========================================================================
[PL_f1_shadow,   Pr_f1_shadow  ] = LogDistanceModel(Pt_dBm, Gt_dBi, Gr_dBi, L, f1, d0, d, n, sigma_on);
[PL_f1_noshadow, Pr_f1_noshadow] = LogDistanceModel(Pt_dBm, Gt_dBi, Gr_dBi, L, f1, d0, d, n, sigma_off);
[PL_f2_shadow,   Pr_f2_shadow  ] = LogDistanceModel(Pt_dBm, Gt_dBi, Gr_dBi, L, f2, d0, d, n, sigma_on);
[PL_f2_noshadow, Pr_f2_noshadow] = LogDistanceModel(Pt_dBm, Gt_dBi, Gr_dBi, L, f2, d0, d, n, sigma_off);

% =========================================================================
% --- Figure 1: Received Power vs Distance — 2.4 GHz ---
% =========================================================================
figure('Color', 'w');
plot(d, Pr_f1_shadow,   'b-', 'LineWidth', 0.8); hold on;
plot(d, Pr_f1_noshadow, 'r-', 'LineWidth', 1.5);
grid on;
title('Log-Normal Shadowing Model — 2.4 GHz');
xlabel('Distance (m)');
ylabel('Received Power (dBm)');
legend('Log-Normal Shadowing (\sigma = 2 dB)', ...
       'No Shadowing — smooth envelope (\sigma = 0 dB)', ...
       'Location', 'SouthWest');

% =========================================================================
% --- Figure 2: Received Power vs Distance — 5 GHz ---
% =========================================================================
figure('Color', 'w');
plot(d, Pr_f2_shadow,   'b-', 'LineWidth', 0.8); hold on;
plot(d, Pr_f2_noshadow, 'r-', 'LineWidth', 1.5);
grid on;
title('Log-Normal Shadowing Model — 5 GHz');
xlabel('Distance (m)');
ylabel('Received Power (dBm)');
legend('Log-Normal Shadowing (\sigma = 2 dB)', ...
       'No Shadowing — smooth envelope (\sigma = 0 dB)', ...
       'Location', 'SouthWest');

% =========================================================================
% --- Figure 3: Path Loss vs Distance — both frequencies ---
% =========================================================================
figure('Color', 'w');
plot(d, PL_f1_shadow,   'b-', 'LineWidth', 0.8); hold on;
plot(d, PL_f1_noshadow, 'r-', 'LineWidth', 1.5);
plot(d, PL_f2_shadow,   'c-', 'LineWidth', 0.8);
plot(d, PL_f2_noshadow, 'm-', 'LineWidth', 1.5);
grid on;
title('Log-Distance Path Loss Model — 2.4 GHz vs 5 GHz');
xlabel('Distance (m)');
ylabel('Path Loss (dB)');
legend('2.4 GHz — Shadowing (\sigma = 2 dB)',        ...
       '2.4 GHz — No Shadowing (\sigma = 0 dB)',     ...
       '5 GHz   — Shadowing (\sigma = 2 dB)',        ...
       '5 GHz   — No Shadowing (\sigma = 0 dB)',     ...
       'Location', 'SouthEast');

% =========================================================================
% --- Print Summary ---
% =========================================================================
fprintf('\n=========================================\n');
fprintf('   Log-Distance Path Loss Model Summary  \n');
fprintf('=========================================\n');
fprintf('Tx Power         : %.0f dBm (1 mW)\n',  Pt_dBm);
fprintf('Tx Antenna Gain  : %.0f dBi\n',          Gt_dBi);
fprintf('Rx Antenna Gain  : %.0f dBi\n',          Gr_dBi);
fprintf('System Losses L  : %.1f\n',              L);
fprintf('Reference dist d0: %.0f m\n',            d0);
fprintf('Path loss exp n  : %.1f\n',              n);
fprintf('Shadowing sigma  : %.0f dB / %.0f dB\n', sigma_on, sigma_off);
fprintf('Frequencies      : %.1f GHz and %.1f GHz\n', f1/1e9, f2/1e9);
fprintf('=========================================\n');