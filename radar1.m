clc;
clear;
close all;

Pt       = 10e3;
f        = 10e9;
G        = 10^(30/10);
sigma    = 1;
L        = 10^(6/10);
Pmin_dBm = -100;
Pmin     = 10^((Pmin_dBm - 30)/10);
c        = 3e8;
lambda   = c/f;

Rmax = ((Pt*G^2*lambda^2*sigma)/((4*pi)^3*L*Pmin))^(1/4);
fprintf('Wavelength = %.4f m\n', lambda);
fprintf('Rmax       = %.2f km\n', Rmax/1000);

fig = figure('Name','Radar Performance Analysis','Position',[100 100 1000 800]);
try
    theme(fig, 'light');
catch
end
set(fig, 'Color', 'w');

R  = linspace(1e3, 1.5*Rmax, 200);
Pr = (Pt*G^2*lambda^2*sigma) ./ ((4*pi)^3 .* R.^4 .* L);

subplot(3,2,1);
plot(R/1000, 10*log10(Pr/1e-3), '-', 'Color', [0 0.447 0.741], 'LineWidth', 1.5);
hold on;
yline(Pmin_dBm, 'r--', 'Sensitivity', 'LineWidth', 1.2);
xline(Rmax/1000, 'k--', sprintf('R_{max} = %.1f km', Rmax/1000));
hold off;
grid on;
xlabel('Range (km)');
ylabel('Received Power (dBm)');
title('Received Power vs Range');

Pt1 = linspace(1e3, 50e3, 200);
R1  = ((Pt1 .* G^2 .* lambda^2 .* sigma) ./ ((4*pi)^3 * L * Pmin)).^(1/4);

subplot(3,2,2);
plot(Pt1/1000, R1/1000, '-', 'Color', [0.850 0.325 0.098], 'LineWidth', 1.5);
grid on;
xlabel('Transmitter Power (kW)');
ylabel('Maximum Range (km)');
title('Tx Power vs Maximum Range');

GdB = linspace(15, 45, 200);
G1  = 10.^(GdB/10);
R2  = ((Pt .* G1.^2 .* lambda^2 .* sigma) ./ ((4*pi)^3 * L * Pmin)).^(1/4);

subplot(3,2,3);
plot(GdB, R2/1000, '-', 'Color', [0.929 0.694 0.125], 'LineWidth', 1.5);
grid on;
xlabel('Antenna Gain (dB)');
ylabel('Maximum Range (km)');
title('Antenna Gain vs Maximum Range');

f1      = linspace(1e9, 20e9, 200);
lambda1 = c ./ f1;
R3      = ((Pt .* G^2 .* lambda1.^2 .* sigma) ./ ((4*pi)^3 * L * Pmin)).^(1/4);

subplot(3,2,4);
plot(f1/1e9, R3/1000, '-', 'Color', [0.494 0.184 0.556], 'LineWidth', 1.5);
grid on;
xlabel('Frequency (GHz)');
ylabel('Maximum Range (km)');
title('Frequency vs Maximum Range');

sigma1 = logspace(-2, 2, 200);
R4     = ((Pt .* G^2 .* lambda^2 .* sigma1) ./ ((4*pi)^3 * L * Pmin)).^(1/4);

subplot(3,2,5);
semilogx(sigma1, R4/1000, '-', 'Color', [0.466 0.674 0.188], 'LineWidth', 1.5);
grid on;
xlabel('Target RCS \sigma (m^2)');
ylabel('Maximum Range (km)');
title('Target RCS vs Maximum Range');

Pmin_dBm1 = linspace(-120, -80, 200);
Pmin1     = 10.^((Pmin_dBm1 - 30)/10);
R5        = ((Pt * G^2 * lambda^2 * sigma) ./ ((4*pi)^3 * L .* Pmin1)).^(1/4);

subplot(3,2,6);
plot(Pmin_dBm1, R5/1000, '-', 'Color', [0.635 0.078 0.184], 'LineWidth', 1.5);
grid on;
xlabel('Receiver Sensitivity P_{min} (dBm)');
ylabel('Maximum Range (km)');
title('Sensitivity vs Maximum Range');

sgtitle('Radar Parametric Analysis', 'FontWeight', 'bold');
