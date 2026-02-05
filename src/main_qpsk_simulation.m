bit_rate = 1000;
num_of_bit = 10000;
symbol_rate = bit_rate/2;
num_of_symbol = num_of_bit/2;

bits = randi([0 1], 2, num_of_symbol);
IQ = 2*bits- 1;   % ממפה ל-1/-1

fs = 50000;  %תדר דגימה
fc = 5000;       % תדר נשיאה
interval = 1/fs;
end_time = num_of_bit/bit_rate - interval;
time = 0:interval:end_time;

samples_per_symbol = fs/symbol_rate;

I = repelem(IQ(1,:), samples_per_symbol);
Q = repelem(IQ(2,:), samples_per_symbol);

cos_carrier = cos(2*pi*fc*time);
sin_carrier = sin(2*pi*fc*time);

tx_signal = I .* cos_carrier(1:length(I)) +Q .* sin_carrier(1:length(Q));

plot(time, tx_signal);
axis([0, 5*(samples_per_symbol/fs), -2, 2]);
N0=1;
[I,Q,dbits]=demod(N0,time,tx_signal,samples_per_symbol,fc);
plot(Q,I,'.')
axis square
