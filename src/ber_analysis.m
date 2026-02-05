N0_values=0.1:0.2:10;
for index=1:length(N0_values),
  N0=N0_values(index),
  [I,Q,dbits]=demod(N0,time,tx_signal,samples_per_symbol,fc);
  BER=sum(sum(dbits!=bits))/prod(size(bits));
  BER_Values(index)=BER;
end
plot(N0_values, BER_Values);

