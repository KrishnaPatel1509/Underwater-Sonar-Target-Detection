%% Underwater Sonar Target Detection
% MATLAB simulation transcribed from Figures 10.1 and 10.2 of the project report.
% The report's code uses three randomly generated target ranges.
% Requires Signal Processing Toolbox functions: designfilt, filtfilt, hilbert.

fs = 200e3;
f0 = 25e3;
B = 10e3;
T = 2e-3;
c = 1500;
SNR_dB = 0;

numTargets = 3;
R_true = sort(50 + (700-50)*rand(1,numTargets));
targetAmp = 0.3 + 0.7*rand(1,numTargets);

fprintf('Actual Target Ranges:\n');
disp(R_true);

t = 0:1/fs:T-1/fs;
k = B/T;
tx = cos(2*pi*((f0-B/2)*t + 0.5*k*t.^2));

N = round(1*fs);
echo = zeros(1,N);

for n = 1:numTargets
    tau = 2*R_true(n)/c;
    d = round(tau*fs);
    if d + length(tx) <= N
        echo(d+1:d+length(tx)) = echo(d+1:d+length(tx)) + targetAmp(n)*tx;
    end
end

signalPower = mean(echo.^2);
noisePow = signalPower/10^(SNR_dB/10);
rx = echo + sqrt(noisePow)*randn(1,N);

bp = designfilt('bandpassiir','FilterOrder',8, ...
    'HalfPowerFrequency1',f0-B/2, ...
    'HalfPowerFrequency2',f0+B/2, ...
    'SampleRate',fs);
rxf = filtfilt(bp,rx);

mf = conv(rxf,flip(tx),'same');
env = abs(hilbert(mf));

nRef = 20;
nGuard = 4;
Pfa = 1e-3;
a = nRef*(Pfa^(-1/nRef)-1);
det = false(1,N);
w = nRef+nGuard;

for i = w+1:N-w
    ref = [env(i-w:i-nGuard-1) env(i+nGuard+1:i+w)];
    threshold = a*mean(ref);
    if env(i) > threshold
        det(i) = true;
    end
end

idx = find(det);
minDistance = round(10/c*fs*2);
detIdx = [];

if ~isempty(idx)
    groups = [1 find(diff(idx)>minDistance)+1];
    for g = 1:length(groups)
        startIdx = groups(g);
        if g < length(groups)
            endIdx = groups(g+1)-1;
        else
            endIdx = length(idx);
        end
        groupIdx = idx(startIdx:endIdx);
        [~,p] = max(env(groupIdx));
        detIdx = [detIdx groupIdx(p)];
    end
end

R_est = detIdx/fs*c/2;
fprintf('\nDetected Target Ranges:\n');
if ~isempty(R_est)
    for n = 1:length(R_est)
        fprintf('Target %d: Estimated Range = %.1f m\n',n,R_est(n));
    end
else
    fprintf('No target found.\n');
end

rangeAxis = (0:N-1)/fs*c/2;
figure;
plot(rangeAxis,env);
hold on;
if ~isempty(detIdx)
    plot(R_est,env(detIdx),'ro','MarkerSize',8,'LineWidth',2);
    legend('Matched Filter Output','Detected Targets');
else
    legend('Matched Filter Output');
end
xlabel('Range (m)');
ylabel('Matched Filter Output');
title('Sonar Multiple Random Target Detection');
grid on;
xlim([0 750]);
