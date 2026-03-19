clc;
clear;
close all;

t = 0:0.001:1;
clean_signal = sin(2*pi*5*t);
noise = 0.5 * randn(size(t));
noisy_signal = clean_signal + noise;

n = 20;
b = fir1(n, 0.2);

filtered_signal = filter(b, 1, noisy_signal);

figure;
subplot(3,1,1); plot(t, clean_signal); title('Original Signal');
subplot(3,1,2); plot(t, noisy_signal); title('Noisy Signal');
subplot(3,1,3); plot(t, filtered_signal); title('Filtered Signal');
