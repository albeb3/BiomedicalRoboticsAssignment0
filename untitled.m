clear;
clc;
close all;
data1=load("data1.mat");
data2=load("data2.mat");
data3=load("data3.mat");
data1=struct2array(data1);
data2=struct2array(data2);
data2=data2';
data3=struct2array(data3);
data3=data3';
%%  The first signals was sampled at 2000Hz EEG
fs_data1=2000;
sample_data1=length(data1); %samples
timedata1= (0:sample_data1-1)/fs_data1; % [s]
figure
subplot(2,1,1)
plot(timedata1,data1)
xlabel('Time [s]')
ylabel('Data1 ') 

data1fft=fft(data1);
data1fft=data1fft(1:sample_data1/2+1);
spectral_density_data1=(1/(fs_data1*sample_data1))*abs(data1fft).^2;
spectral_density_data1(2:end-1)=2*spectral_density_data1(2:end-1);
freq_data1=0:fs_data1/sample_data1:fs_data1/2;
subplot(2,1,2)
plot(freq_data1,pow2db(spectral_density_data1))

%% First Signal Filtered with notch filter IIR 50 hz 
wo= 50/(fs_data1/2);
bw=wo/35;
[b,a]=designNotchPeakIIR(Response="notch",FilterOrder=10,CenterFrequency=0.50,Bandwidth=0.3);
filtered_eeg= filtfilt(b,a,data1)
figure;
subplot(2,2,1);
plot(timedata1,filtered_eeg)
title('EEG Signal Filtered(removed 59HZ noise)')
xlabel('Tempo (s)')
ylabel('Amplitude')

%% The second signal was sampled at 166Hz motion data
fs_data2=166;
sample_data2=length(data2); %samples
timedata2= [0:sample_data2-1]/fs_data2; % [s]
figure
subplot(2,1,1)
plot(timedata2,data2)
xlabel('Time [s]')
ylabel('Data1 ') 

data2fft=fft(data2);
data2fft=data2fft(1:sample_data2/2+1);
spectral_density_data2=(1/(fs_data2*sample_data2))*abs(data2fft).^2;
spectral_density_data2(2:end-1)=2*spectral_density_data2(2:end-1);
freq_data2=0:fs_data2/sample_data2:fs_data2/2;
subplot(2,1,2)
plot(freq_data2,pow2db(spectral_density_data2))

%% The third signal was sampled at 250Hz EMG
fs_data3=250;
sample_data3=length(data3); %samples
timedata3= [0:sample_data3-1]/fs_data3; % [s]
figure
subplot(2,1,1)
plot(timedata3,data3)
xlabel('Time [s]')
ylabel('Data1 ') 

data3fft=fft(data3);
data3fft=data3fft(1:sample_data3/2+1);
spectral_density_data3=(1/(fs_data3*sample_data3))*abs(data3fft).^2;
spectral_density_data3(2:end-1)=2*spectral_density_data3(2:end-1);
freq_data3=0:fs_data3/sample_data3:fs_data3/2;
subplot(2,1,2)
plot(freq_data3,pow2db(spectral_density_data3))
