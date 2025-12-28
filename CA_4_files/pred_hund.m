p = 100; 
a = lpc(male_a, p); 
fs = 8000; 
[h, w] = freqz(1, a, 512, fs); 
figure; 
plot(w, 20*log10(abs(h))); 
xlabel("Frequency (Hz)"); 
ylabel("Magnitude (dB)"); 
title("LPC Spectrum (p = 100) "); 