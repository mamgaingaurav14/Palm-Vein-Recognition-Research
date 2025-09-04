% Read the input image
img = imread('/src/input/1.png');

% Convert to grayscale if the image is in RGB
if size(img, 3) == 3
    img = rgb2gray(img);
end

% Resize the image to 256x256 using bicubic interpolation
resized_img = imresize(img, [256, 256], 'bicubic');

% Apply median filtering with a 10x10 kernel
median_filtered = medfilt2(resized_img, [10 10]);

% Apply CLAHE (Contrast-Limited Adaptive Histogram Equalization)
clahe_img = adapthisteq(median_filtered);

% Apply Anisotropic Diffusion Filtering
num_iter = 15; % Number of iterations
kappa = 30; % Edge threshold
lambda = 0.25; % Conductance coefficient
adf_img = anisodiff2D(double(clahe_img), num_iter, kappa, lambda, 1);

% Apply closing morphology operation
se = strel('disk', 5); % Structuring element
closed_img = imclose(adf_img, se);

% Subtracting the ADF image from the closed image
subtracted_img = imsubtract(uint8(closed_img), uint8(adf_img));

% Display results
figure;
subplot(2, 4, 1), imshow(img), title('Original Image');
subplot(2, 4, 2), imshow(resized_img), title('Resized Image');
subplot(2, 4, 3), imshow(median_filtered), title('Median Filtering');
subplot(2, 4, 4), imshow(clahe_img), title('CLAHE');
subplot(2, 4, 5), imshow(mat2gray(adf_img)), title('Anisotropic Diffusion');
subplot(2, 4, 6), imshow(closed_img, []), title('Closing Operation');
subplot(2, 4, 7), imshow(subtracted_img, []), title('Subtracted Image');

bin = imbinarize(subtracted_img);
subplot(2, 4, 8), imshow(bin, []), title('binary image');





% Create directional filters (e.g., 0 to 150 degrees in 30-degree steps)
angles = 0:30:150;
filters = cell(1, length(angles));
w = 9; % size of filter

for i = 1:length(angles)
    angle = angles(i);
    filters{i} = fspecial('motion', w, angle);
end
% Read the grayscale input image
I = subtracted_img;
if size(I,3) == 3
    I = rgb2gray(I);
end
I = im2double(I);

% Apply each directional filter and store the result
responses = zeros([size(I), length(filters)]);
for i = 1:length(filters)
    responses(:,:,i) = imfilter(I, filters{i}, 'replicate');
end
% Combine the filtered images by taking the max response at each pixel
enhanced = max(responses, [], 3);
% Normalize and display
enhanced = mat2gray(enhanced);  % Scale to [0,1]
figure;
imshow(enhanced);
title('Enhanced Palm Vein Image using Directional Filters');
bw = imbinarize(enhanced, 'adaptive', 'ForegroundPolarity','bright','Sensitivity',0.5);
bw = bwmorph(bw, 'close');
bw = bwareaopen(bw, 50);

bw = imdilate(bw, strel('line', 3, 0));
bw = imclose(bw, strel('disk', 2));
bw = bwmorph(bw, 'bridge');
bw = bwmorph(bw, 'thin', Inf);

% remove small objects
figure;
imshow(bw);


writematrix(bw, 'image_pixels.csv');
imwrite(bw, 'final.png');
% Function for Anisotropic Diffusion
function diff_im = anisodiff2D(im, num_iter, kappa, lambda, option)
    im = double(im);
    [rows, cols] = size(im);
    diff_im = im;
    
    for i = 1:num_iter
        % Compute gradients
        nablaN = diff_im([1 1:rows-1], :) - diff_im;
        nablaS = diff_im([2:rows rows], :) - diff_im;
        nablaE = diff_im(:, [2:cols cols]) - diff_im;
        nablaW = diff_im(:, [1 1:cols-1]) - diff_im;
        
        % Compute diffusion function
        if option == 1
            cN = exp(-(nablaN/kappa).^2);
            cS = exp(-(nablaS/kappa).^2);
            cE = exp(-(nablaE/kappa).^2);
            cW = exp(-(nablaW/kappa).^2);
        else
            cN = 1./(1 + (nablaN/kappa).^2);
            cS = 1./(1 + (nablaS/kappa).^2);
            cE = 1./(1 + (nablaE/kappa).^2);
            cW = 1./(1 + (nablaW/kappa).^2);
        end
        
        % Update the image
        diff_im = diff_im + lambda * (cN.*nablaN + cS.*nablaS + cE.*nablaE + cW.*nablaW);
    end
end


% Load the binary CSV file
data = readmatrix('image_pixels.csv');

% Perform uniform sampling (every 20th point)
samplingRate = 9;
sampledData = data(1:samplingRate:end, 1:samplingRate:end);

% Count the number of ones in the sampled data
numberOfOnes = sum(sampledData(:) == 1);

% Display the count
fprintf('Number of ones in the sampled data: %d\n', numberOfOnes);



% Convert binary matrix to string representation
[rows, cols] = size(sampledData);
stringResult = '';

for i = 1:rows
    rowString = '';
    for j = 1:cols
        if sampledData(i,j) == 1
            rowString = [rowString, '1'];
        else
            rowString = [rowString, '0'];
        end
    end
    stringResult = [stringResult, rowString]; % [stringResult, rowString, '\n'];
end

% Display the string representation
disp('String representation of sampled binary data:');
disp(stringResult);

% Save the sampled data
writematrix(sampledData, 'sampled_binary_data.csv');

% Save the string representation to a text file
fileID = fopen('binary_string_result.txt', 'w');
fprintf(fileID, '%s', stringResult);
fclose(fileID);
