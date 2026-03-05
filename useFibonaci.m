
clc;
clear;
close all;

A = 1:13;

B = arrayfun(@fibonaci, A);

R = B(2:end) ./ B(1:end-1);

gRatio = (1 + sqrt(5))/2;
grArr = ones(length(A)) .* gRatio;

figure(1);
hold on;
    plot(R);
    plot(grArr);
    legend("f(n) / f(n-1)", "Golden Ratio");
hold off;

figure(2);
    n = 0:10;
    theta = n * (pi/2);
    polarplot(theta, B(1:11));
    hold on

    t1 = linspace(0, (pi/4), 1000);
    r1 = 0;

    t = linspace(0, (4*pi), 1000);
    w = (2/pi)*log(gRatio);
    r = -2 * exp(w * t);
    polarplot(t, r);

    legend("Fibonaci Squence", "Golden Ratio");

    hold off