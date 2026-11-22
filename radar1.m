clc; clear all; close all;
% radar max range

Pt=10e3; f=10e9; c=3e8;
lam=c/f;
Gt=10^(30/10); Gr=10^(30/10);
sig=1;
L=10^(6/10);
Pmin=10^((-100-30)/10); % dBm -> W

Rmax=((Pt*Gt*Gr*sig*lam^2)/((4*pi)^3*Pmin*L))^0.25;
disp(['Rmax = ',num2str(Rmax),' m'])
disp(['Rmax = ',num2str(Rmax/1000),' km'])

% Pr vs R
R=100:10:1.2*Rmax;
Pr=(Pt*Gt*Gr*sig*lam^2)./((4*pi)^3*R.^4*L);
Pr_dbm=10*log10(Pr)+30;

plot(R/1000,Pr_dbm,'b'); hold on
plot(R/1000,-100*ones(size(R)),'r--')
plot([Rmax Rmax]/1000,[min(Pr_dbm) max(Pr_dbm)],'g--')
xlabel('Range (km)'); ylabel('Pr (dBm)')
title('Pr vs R')
legend('Pr','Pmin','Rmax')
grid on
