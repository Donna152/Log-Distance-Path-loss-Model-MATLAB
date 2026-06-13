function [Pr_dBm, PL_dB] = FriisModel(Pt_dBm, Gt_dBi, Gr_dBi, f, d, L, n)
    % FRIISMODEL Calculates received power and path loss based on the Friis 
    % transmission equation extended for non-free space environments.
    %
    % Inputs:
    %   Pt_dBm  = Power transmitted in dBm
    %   Gt_dBi  = Transmitting antenna gain in dBi
    %   Gr_dBi  = Receiving antenna gain in dBi
    %   f       = Frequency in Hz
    %   d       = Distance in meters
    %   L       = Other system losses (linear factor, e.g., 1 for no loss)
    %   n       = Path loss exponent (e.g., 2 for free space)
    
    % Speed of light in m/s
    c = 3e8; 
    
    % Calculate wavelength (lambda = c / f)
    lambda = c / f;
    
    % Calculate Path Loss in dB
    % Formula: PL(dB) = 20log10(4*pi*d/lambda) + 10*n*log10(d/d0) + 10*log10(L)
    % Based on your provided snippet:
    PL_dB = 20 * log10(4 * pi) - 20 * log10(lambda) + 10 * n * log10(d) + 10 * log10(L);
    
    % Calculate Received Power in dBm
    % Formula: Pr = Pt + Gt + Gr - PL
    Pr_dBm = Pt_dBm + Gt_dBi + Gr_dBi - PL_dB;
end