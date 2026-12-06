# Radio-Frequency
First RF projects

1. Colpitts Oscillator

The file Colpitts_oscillator.m shows the steps to design a 100 kHz oscillator. For other frequencies it is advisable to use:
- C2 = 320e-9, C1 = 470e-9 for 10 kHz and 5 kHz since the L would be to high; k = 3
- For 100 kHz and 200 kHz use C2 = 32e-9, C1 = 68e-9; k = 2.5

The file sintetizza.m is used in order to synthesize a component:
- if the percentage error < error threshold --> it gives the combination of only 2 components;
- if the percentage error > error threshold --> it gives also the combination of 3 componentes.

2. AM Modulator

The AM Modulator is based on 2 oscillators: a 10 kHz signal from oscillator 1 enters the collector of oscillator 2. Ensure that since the 10 kHz will be centered around 4.5 V the biasing network of oscillator 2 must be done considering a DC supply of 4.5 V. In addition a pass-band filter must be designed, after the buffer of oscillator 2, in order to attenuate the 10 kHz signal.

3. Mixer Passive

For the mixer the 2 signals used are 100 kHz and 200 kHz. A diode bridge is implemented with a final filter selecting the up-conversion product (300 kHz). The goal is to implement the mixer and ensure that the up-conversion and down-conversion products are sufficiently far from one another so that the pass-band filter is less selective and easier to implement.

4. Mixer Active

For the Active Mixer for the 300 kHz oscillator k = 3 is used while for the 200 kHz oscillator a k = 2.5 is used. For the final filter the down conversion product is selected and the code is Mixer.m

