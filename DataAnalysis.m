%% 实验数据标准化统计分析脚本
% 功能：读取原始实验数据，计算各项指标的统计值，并对 IACO_FMO 进行 t 显著性检验
% 日期：2026/05/18

clear; clc;

%% 第一步：数据读取
% 指定处理 result1.xlsx 或最新的 result*.xlsx
resDir = pwd;
targetFile = 'result6.xlsx'; % 按照用户要求，默认处理 result1.xlsx

if ~exist(fullfile(resDir, targetFile), 'file')
    % 如果 result1.xlsx 不存在，寻找最新的 result*.xlsx
    files = dir(fullfile(resDir, 'result*.xlsx'));
    if isempty(files)
        error('未找到任何 result*.xlsx 原始数据文件，请先运行 mainTest.m');
    end
    [~, idx] = max([files.datenum]);
    targetFile = files(idx).name;
end

fprintf('正在处理原始实验数据: %s\n', targetFile);
rawData = readtable(targetFile);
algorithms = unique(rawData.Algorithm, 'stable');
metrics = {'Runtime', 'Length', 'Turns', 'HeightRMSE', 'Score'};

%% 第二步：基础统计分析 (Max, Min, Mean, Std)
summaryTable = table();

for i = 1:length(algorithms)
    algo = algorithms{i};
    algoData = rawData(strcmp(rawData.Algorithm, algo), :);
    
    for j = 1:length(metrics)
        metric = metrics{j};
        val = algoData.(metric);
        
        row = table({algo}, {metric}, max(val), min(val), mean(val), std(val), ...
            'VariableNames', {'Algorithm', 'Metric', 'Max', 'Min', 'Mean', 'Std'});
        summaryTable = [summaryTable; row];
    end
end

%% 第三步：IACO_FMO 算法的 t 显著性统计校验
% 核心指标：Runtime, Length, Turns, HeightRMSE
targetAlgo = 'IACO_FMO';
tTestResults = table();

if ismember(targetAlgo, algorithms)
    targetData = rawData(strcmp(rawData.Algorithm, targetAlgo), :);
    otherAlgos = algorithms(~strcmp(algorithms, targetAlgo));
    
    for i = 1:length(otherAlgos)
        otherAlgo = otherAlgos{i};
        otherAlgoData = rawData(strcmp(rawData.Algorithm, otherAlgo), :);
        
        for j = 1:length(metrics)
            metric = metrics{j};
            % 执行双样本 t 检验 (使用 Welch's t-test，不假设方差相等，更科学)
            try
                [h, p] = ttest2(targetData.(metric), otherAlgoData.(metric), 'Vartype', 'unequal');
                
                % 计算均值差异，用于判定优劣方向
                mean_target = mean(targetData.(metric));
                mean_other = mean(otherAlgoData.(metric));
                mean_diff = mean_target - mean_other;
                
                % 判定结论 (针对路径规划：所有指标均为越小越好)
                if h == 1 && mean_diff < 0
                    conclusion = 'Significantly Better';
                elseif h == 1 && mean_diff > 0
                    conclusion = 'Significantly Worse';
                else
                    conclusion = 'No Significant Difference';
                end
                
                tRow = table({otherAlgo}, {metric}, h, p, mean_diff, {conclusion}, ...
                    'VariableNames', {'ComparisonAlgorithm', 'Metric', 'IsSignificant', 'P_Value', 'MeanDiff', 'Conclusion'});
                tTestResults = [tTestResults; tRow];
            catch
                % 如果没有统计工具箱，h 和 p 可能无法计算
                warning('无法执行 t 检验，可能缺少 Statistics and Machine Learning Toolbox');
            end
        end
    end
else
    warning('数据中未发现算法 %s，跳过 t 检验。', targetAlgo);
end

%% 第四步：导出统计分析结果
outputFile = fullfile(resDir, ['Summary_', targetFile]);
writetable(summaryTable, outputFile, 'Sheet', 'BasicStatistics');
if ~isempty(tTestResults)
    writetable(tTestResults, outputFile, 'Sheet', 'T_Test_IACO_FMO');
end

fprintf('\n========================================================\n');
fprintf('统计分析完成！\n');
fprintf('1. 基础统计结果已保存至: %s (工作表: BasicStatistics)\n', outputFile);
if ~isempty(tTestResults)
    fprintf('2. IACO_FMO 的 t 检验结果已保存至同文件的工作表: T_Test_IACO_FMO\n');
end
fprintf('3. 原始数据文件 %s 保持完整，未做任何修改。\n', targetFile);
fprintf('========================================================\n');
