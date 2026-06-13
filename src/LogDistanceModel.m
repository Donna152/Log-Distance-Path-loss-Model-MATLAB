function [PL_dB, Pr_dBm] = LogDistanceModel(Pt_dBm, Gt_dBi, Gr_dBi, L, f, d0, d, n, sigma)
% =========================================================================
% LogDistanceModel: Computes path loss and received power using the
% Log-Distance Path Loss Model with optional log-normal shadowing.
%
% Inputs:
%   Pt_dBm  - Transmitted power (dBm)
%   Gt_dBi  - Transmitter antenna gain (dBi)
%   Gr_dBi  - Receiver antenna gain (dBi)
%   L       - System losses factor (linear, L >= 1)
%   f       - Carrier frequency (Hz)
%   d0      - Reference distance (m)
%   d       - Distance array (m)
%   n       - Path loss exponent
%   sigma   - Shadowing standard deviation (dB), set 0 for no shadowing
%
% Outputs:
%   PL_dB   - Path loss array (dB)
%   Pr_dBm  - Received power array (dBm)
% =========================================================================

    c      = 3e8;
    lambda = c / f;

    % Reference path loss at d0 using Friis equation (dB)
    PL_d0_dB = 20 * log10(4 * pi * d0 / lambda);

    % Log-normal shadowing term (zero-mean Gaussian, std = sigma)
    chi = sigma * randn(1, length(d));              % chi ~ N(0, sigma^2)

    % Log-distance path loss model
    PL_dB = PL_d0_dB + 10 * n * log10(d / d0) + chi;

    % Received power
    Pr_dBm = Pt_dBm + Gt_dBi + Gr_dBi - PL_dB - 10 * log10(L);
end