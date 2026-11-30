% 1. Generate Synthetic Audio Data
Fs = 44100; % Sample rate (44.1 kHz)
t = (0:1/Fs:5); % 5 seconds of time

% Create ambient street noise 
ambient_noise = 0.1 * randn(size(t)); 

% Create a sudden disaster spike at 2.5 seconds
explosion = zeros(size(t));
explosion(t > 2.5 & t < 2.6) = 2.5 * sin(2*pi*500*t(t > 2.5 & t < 2.6));

% Combine
y = ambient_noise + explosion;


% 2. Calculate the statistical math
mean_val = mean(y);
std_val = std(y);
threshold_pos = mean_val + (3 * std_val);
threshold_neg = mean_val - (3 * std_val);
fprintf('\n--- A.H.E.A.D. STATISTICAL PROFILING ---\n');
fprintf('Calculated Mean: %.4f\n', mean_val);
fprintf('Standard Deviation (sigma): %.4f\n', std_val);
fprintf('Upper 3-Sigma Threshold: %.4f\n\n', threshold_pos);

% Generate Plot 1: Raw Waveform
figure(1);
plot(t, y, 'b');
title('Raw Time-Domain Acoustic Waveform');
xlabel('Time (seconds)');
ylabel('Amplitude');
ylim([-3 3]);
grid on;

% Generate Plot 2: The 3-Sigma Threshold
figure(2);
plot(t, y, 'b');
hold on;
yline(threshold_pos, 'r', 'LineWidth', 2, 'Label', '+3\sigma Threshold');
yline(threshold_neg, 'r', 'LineWidth', 2, 'Label', '-3\sigma Threshold');
title('3\sigma Dynamic Thresholding & Anomaly Isolation');
xlabel('Time (seconds)');
ylabel('Amplitude');
ylim([-3 3]);
legend('Ambient Audio', 'Detection Thresholds', 'Location', 'northeast');
grid on;
hold off;
