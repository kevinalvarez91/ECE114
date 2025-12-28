load_in; 
fs = 8000; 
x = male_a; 

orders = [4 6 8 10 12]; 

for p = orders
    a = lpc(x, p); 

    figure;
    [h, w] = freqz(1, a, 512, fs);
    plot(w, 20*log10(abs(h)));
    xlabel('Frequency (Hz)');
    ylabel('Magnitude (dB)');
    title(['LPC Spectrum (p = ' num2str(p) ')']);

    % --- Plot pole-zero diagram ---
    figure;
    pzmap(1, a);
    title(['Pole-Zero Plot (p = ' num2str(p) ')']);
end