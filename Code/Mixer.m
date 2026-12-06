clear all
clc

%% Mixer
%% Parametri Mixer
Ic = 5 * 10^-3;
beta = 100;
Vcc = 9;
Vce_sat = 0.2;
Vbe_on = 0.7;
Vt = 26 * 10^-3;
f_RF = 200 * 10^3;
f_LO = 100 * 10^3;
Ib = Ic / beta;
Vpp_emettitore = 5; % è la dinamica Vpp del segnale che entra nell'emettitore
Vc_pk = 2;  % Massima escursione del collettore verso il basso

%% Parametri buffer
Ic_buffer = 2.24 * 10^-3;
Ib_buffer = Ic_buffer / beta;
Ie_buffer = Ic_buffer + Ib_buffer;
Re_buffer = 470;
re_buffer = Vt / Ie_buffer;

Zout_buffer = (Re_buffer * re_buffer) / (Re_buffer + re_buffer);  % all'incirca 


%% Dimensionamento Re
Ie = Ic + Ib;

% Stabilita termica: approssimazione con base ben polarizzata
alpha_Vbe = 2e-3;    % V/°C, valore assoluto
Delta_T = 50;       % °C
errore_termico = 0.05;
Re_min = alpha_Vbe * Delta_T / (errore_termico * Ie);

Ve_pk = Vpp_emettitore / 2;
Vc_Q = Vcc;         % approssimazione: caduta DC della bobina trascurata
Vce_margine = 1;    % V, margine progettuale scelto, non Vce_sat




Re_max = (Vc_Q - Vc_pk - Ve_pk - Vce_margine) / Ie;

fprintf('Intervallo preliminare: %.1f < Re < %.1f ohm\n', ...
    Re_min, Re_max);

if Re_max <= Re_min
    error('Nessuna Re soddisfa entrambi i vincoli con questi parametri.');
end

% Resistenza effettivamente scelta
if Zout_buffer < Re_min
    Re_reale = Re_min;
elseif Zout_buffer > Re_max
    Re_reale = Re_max;
else 
    Re_reale = Zout_buffer;
end


%% Filtro in uscita
f_out = abs(f_RF - f_LO);
wout = 2 * pi * f_out;
Rl = 680;   % lo imposti tu
Q = 10.5;
L = Rl / (wout * Q);
C = 1 / (wout^2 * L);

%% Sintesi dei componenti
Re_reale = sintetizza('R',Re_reale,2, 'Re_reale');
Rl_reale = sintetizza('R',Rl,2, 'Rl_reale');
L_reale = sintetizza('L',L,2, 'L_reale');
C_reale = sintetizza('C',C,2, 'C_reale');

% Unisco tutte le tabelle
tabellaFinale = [
    Re_reale.matrice;
    Rl_reale.matrice;
    L_reale.matrice;
    C_reale.matrice;
];

disp(tabellaFinale);