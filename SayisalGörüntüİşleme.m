% SAYISAL GÖRÜNTÜ İŞLEME PROJESİ: UZAMSAL FİLTRELEME UYGULAMALARI
clear all; 
close all;
clc;

%  AŞAMA 1: Görüntüyü Yükleme ve Ön İşleme 
fileName = 'proje.jpg'; 

% Görüntüyü okuma
originalRGB = imread(fileName);

% Renkli görüntüyü gri tonlamaya (grayscale) çevirme
grayImage = rgb2gray(originalRGB);

% Görüntüyü double formatına çevirme (filtreleme işlemleri için daha uygun olabilir)
grayImageDouble = im2double(grayImage);

% Orijinal ve Gri Tonlamalı Görüntüyü Gösterme
figure('Name', 'Aşama 1: Orijinal ve Gri Tonlamalı Görüntü'); 
subplot(1, 2, 1);
imshow(originalRGB);
title('Orijinal Renkli Görüntü');

subplot(1, 2, 2);
imshow(grayImage);
title('Gri Tonlamalı Görüntü'); 


% AŞAMA 2: Gürültü Ekleme 

% Gri tonlamalı görüntüye Tuz-Biber gürültüsü ekleme
% 0.02 = %2 gürültü yoğunluğu
noisyImage = imnoise(grayImage, 'salt & pepper', 0.02); 

% Gürültülü görüntüyü gösterme
figure('Name', 'Aşama 2: Tuz-Biber Gürültüsü Eklenmiş Görüntü');
imshow(noisyImage);
title('Tuz-Biber Gürültüsü Eklenmiş (Yoğunluk: 0.02)');


% AŞAMA 3: Filtreleme ve İyileştirme Uygulamaları 


% 1. Medyan Filtresi (Tuz-Biber Gürültüsü için ideal)
% 3x3 pencerelik filtreleme
medianFilteredImage = medfilt2(noisyImage, [3 3]); 

% 2. Ortalama Filtre (Yumuşatma ve Gürültü Giderme)
% 3x3 ortalama çekirdeği oluşturma
meanKernel = fspecial('average', [3 3]); 
meanFilteredImage = imfilter(noisyImage, meanKernel);

% 3. Gaussian Filtresi (Doğal Yumuşatma)
% Sigma=1 olan 3x3 Gaussian çekirdeği oluşturma
gaussianKernel = fspecial('gaussian', [3 3], 1); 
gaussianFilteredImage = imfilter(grayImage, gaussianKernel); 

% 4. Sobel Filtresi (Kenar Belirleme)
% Gürültüsüz gri görüntü üzerinde kenar belirleme
sobelEdges = edge(grayImage, 'sobel'); 


% AŞAMA 4: Sonuçların Karşılaştırmalı Olarak Gösterilmesi 

figure('Name', 'Uzamsal Filtreleme Projesi Sonuçları Karşılaştırması', 'Position', [100 100 1200 800]);

% 1. Orijinal Gri Görüntü
subplot(2, 3, 1);
imshow(grayImage);
title('1. Orijinal Gri Görüntü');

% 2. Tuz-Biber Gürültüsü Eklenmiş
subplot(2, 3, 2);
imshow(noisyImage);
title('2. Tuz-Biber Gürültüsü Eklenmiş');

% 3. Sobel (Kenar Belirleme)
subplot(2, 3, 3);
imshow(sobelEdges);
title('3. Sobel (Kenar Belirleme)');
% 

% 4. Ortalama Filtre
subplot(2, 3, 4);
imshow(meanFilteredImage);
title('4. Ortalama Filtresi (Gürültü Giderimi ve Yumuşatma)');

% 5. Medyan Filtre (BAŞARILI)
subplot(2, 3, 5);
imshow(medianFilteredImage);
title('5. Medyan Filtresi (BAŞARILI: Tuz-Biber Giderildi)');
% 

% 6. Gaussian (Doğal Yumuşatma)
subplot(2, 3, 6);
imshow(gaussianFilteredImage);
title('6. Gaussian (Doğal Yumuşatma)');


figure('Name', 'Medyan Filtresi Tekli Sonuç');
imshow(medianFilteredImage);
title('Medyan Filtresi Uygulanmış Görüntü (Gürültüden Arındırılmış)');

figure('Name', 'Ortalama Filtresi Sonucu');
imshow(meanFilteredImage);
title('Ortalama Filtresi (Gürültü Yayılımı ve Bulanıklaştırma Etkisi)');

figure('Name', 'Gaussian Filtresi Sonucu');
imshow(gaussianFilteredImage);
title('Gaussian Filtresi (Doğal Yumuşatma ve Ön İşleme)');

figure('Name', 'Sobel Kenar Belirleme Sonucu');
imshow(sobelEdges);
title('Sobel Kenar Belirleme ');

figure('Name', 'Gri Tonlamalı Görüntü Sonucu');
imshow(grayImage);
title('Gri Tonlamalı Görüntü ');

