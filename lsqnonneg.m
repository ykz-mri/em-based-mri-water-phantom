clear all;

dirfile = 32;
V1 = double(reshape(WM1, [], length(dirfile)));  % <-- (see notes) reshape WM1 into [N x numDirs]
V2 = V1';

% % % % % % % % % Value scaling / adjustment
V1 = double(reshape(WM1, [], 32));
V2 = V1';

% max(V2(:))
% max(V1(:))

% % % % % % % % % Non-negative least squares (NNLS)
TE = (6:6:192)';
T2 = 6:6:192;
D  = exp(-TE ./ T2);

% Number of unknown variables (T2 components)
numVars = 32;
xvalue  = 1;

% Preallocate a cell array to store each component
M = cell(1, numVars);

% Initialize each cell with a zero vector
for i = 1:numVars
    M{i} = zeros(xvalue, 1);
end

% Solve NNLS (parallelizable if needed)
for j = 1:xvalue
    x = lsqnonneg(D, V2(:, j));
    for i = 1:numVars
        M{i}(j) = x(i);
    end
end

% Export results to base workspace as M1, M2, ..., M32
for i = 1:numVars
    assignin('base', sprintf('M%d', i), M{i});
end

% % % % Display / post-processing
for i = 1:numVars
    varName = sprintf('M%d', i);
    reshapedVar = reshape(eval(varName), [1, 1]);
    eval([varName ' = reshapedVar;']);
end

% Concatenate variables horizontally
combinedMatrix = [];
for i = 1:numVars
    varName = sprintf('M%d', i);
    combinedMatrix = [combinedMatrix, eval(varName)];
end

% Thresholding: set values with magnitude <= 0.5 to zero
for i = 1:numVars
    varName = sprintf('M%d', i);
    eval([varName '(abs(' varName ') <= 0.5) = 0;']);
end

% Compute the sum of each component
sums = zeros(1, 32);
for i = 1:numVars
    varName = sprintf('M%d', i);
    sums(i) = sum(eval(varName), 'all');
end

imagesc(M23)

plot(T2, sums)
sums = [sums, 0];
T2   = [T2, 0];

figure(1), montage(M1, M2)
