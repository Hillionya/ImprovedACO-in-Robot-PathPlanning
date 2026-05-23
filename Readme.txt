This function implements a path planning method that hybridizes fish migration optimization with an improved ant colony algorithm. It searches for an optimal route from a start to a destination on a grid map. The objective integrates three criteria: path length, standard deviation of terrain heights, and number of turns, weighted into a composite score.

Key mechanisms:

- Fish agents: Each fish has an energy level and a stage. High energy promotes global exploration (random action selection), while low energy switches to local exploitation guided by a pheromone matrix.
- Pheromone update: Only the best fish in each generation deposits pheromones along its path; all pheromones decay over time, steering subsequent searches toward promising regions.
- Energy and stage control: Energy naturally decays per iteration. Finding a better solution grants an energy reward. Depleted energy resets the fish and reduces its stage. When the stage exceeds a threshold, the fish is forcibly reset to avoid premature convergence.
- Direction caching: Legal moves from each cell are precomputed and cached to reduce redundant computation.

Inputs include the distance matrix, start/destination coordinates, height matrix, maximum iterations, population size, maximum energy, and stage threshold. Outputs are the best route per iteration (including length, height variance, turns, composite score) and the final shortest path.

This algorithm is well‑suited for mobile robot path planning in terrain‑aware, multi‑constraint environments.



Statistical Analysis of Experimental Data

1. Overview of Statistical Analysis Methods
This project evaluates the performance of path planning algorithms using a combination of standardized descriptive statistics and inferential statistics. For the data generated from 30 independent runs of each algorithm, the following processing steps are applied.

2. Descriptive Statistics 
For each metric (runtime, path length, number of turns, height mean squared error, comprehensive score), the following statistics are computed:  
- Max: The worst/maximum performance of the metric across 30 runs.  
- Min: The best/minimum performance of the metric across 30 runs.  
- Mean: The arithmetic mean of the 30 runs, reflecting the average performance level of the algorithm.  
- Std (Standard Deviation): Reflects the dispersion of the data; a smaller standard deviation indicates higher stability of the algorithm.

3. Significance Testing – Scientific Basis  
To verify whether the performance improvement of the IACO_FMO algorithm over comparison algorithms (e.g., ACO, A*) is statistically significant rather than due to chance, the following method is used:  
- Method: Two-sample t-test.  
- Refinement: Welch’s t-test (does not assume equal variances).

Scientific Justification:  
- Sample size (n=30): According to the Central Limit Theorem, when the sample size n ≥ 30, the distribution of sample means tends toward a normal distribution. This satisfies the basic assumption of the t-test, making the inferential results highly reliable.  
- Heteroscedasticity handling: In algorithm comparisons, the stability (variance) of different algorithms often differs. Welch’s t-test adjusts the degrees of freedom and maintains a low Type I error rate even when the two sample variances are unequal, making it more rigorous than the standard t-test.  
- Hypothesis testing logic:  
  * Null hypothesis (H0): There is no significant difference in the mean of a given metric between IACO_FMO and the comparison algorithm.  
  * Alternative hypothesis (H1): There is a significant difference between the two.  
  * Significance level (alpha): Set to 0.05.  
  * Outcome determination: When p-value < 0.05, the null hypothesis is rejected, and the performance improvement of IACO_FMO is considered significant at the 95% confidence level.  
  * Directional determination (important): In this project, all metrics (time, length, turns, height, score) are “lower is better”.  
    - If h=1 and MeanDiff < 0: IACO_FMO is significantly better than the comparison algorithm.  
    - If h=1 and MeanDiff > 0: IACO_FMO is significantly worse than the comparison algorithm.  
    - If h=0: There is no statistically significant difference between the two.

4. File Descriptions  
- resultX.xlsx: Raw experimental data containing each record from the 30 repeated runs.  
- Summary_resultX.xlsx:  
  * Sheet 'BasicStatistics': Summarizes Max/Min/Mean/Std for each algorithm.  
  * Sheet 'T_Test_IACO_FMO': Records the p‑values and significance decisions (h=1 indicates significance) for comparisons between IACO_FMO and other algorithms.



该函数实现了一种融合鱼群迁移优化与改进蚁群算法的路径规划方法，用于在栅格地图上寻找从起点到终点的最优路径。算法综合考虑路径长度、地形高度均方差以及转弯次数三个目标，通过加权求和得到综合评分。

核心机制包括：
- 鱼群个体：每条“鱼”携带能量值和阶段状态。能量充足时倾向于全局探索（随机选择下一步）；能量较低时则利用信息素矩阵进行局部开发。
- 信息素更新：每代仅由最优个体在路径上留下信息素，并随时间衰减，引导后续搜索。
- 能量与阶段调控：能量随迭代自然衰减，找到更优解可获能量奖励；能量耗尽则重置并降低阶段。阶段达到阈值后强制重置，防止种群早熟。
- 方向缓存：预计算每个栅格的合法移动方向，减少重复计算。

函数输入包括距离矩阵、起终点坐标、高度矩阵、最大迭代次数、鱼群规模、最大能量及阶段阈值等；输出历代最优路径及其长度、高度方差、转弯次数和综合得分，最终返回全局最短路径与长度。该算法适用于地形复杂、多约束的移动机器人路径规划问题。



实验数据统计分析说明

1. 统计分析方法概述
本项目对路径规划算法的性能评估采用了标准化的描述性统计与推断性统计相结合的方法。针对每种算法独立运行 30 次产生的数据，进行以下处理：

2. 描述性统计 (Descriptive Statistics)
对每个指标（运行时间、路径长度、转弯次数、高度均方差、综合得分）计算以下统计量：
- 最大值 (Max): 该指标在 30 次运行中的最差/最大表现。
- 最小值 (Min): 该指标在 30 次运行中的最优/最小表现。
- 平均值 (Mean): 30 次运行的算术平均，反映算法的平均性能水平。
- 标准差 (Std): 反映数据的离散程度，标准差越小说明算法的稳定性越高。

3. 显著性校验 (Significance Testing) - 科学依据
为了验证 IACO_FMO 算法相对于对比算法（如 ACO, Astar 等）的性能提升是否具有统计学意义，而非偶然因素导致，我们采用了：
- 方法：双样本 t 检验 (Two-Sample t-test)。
- 优化：使用了 Welch's t-test (不假设方差相等)。

科学性说明：
- 样本量 (n=30): 根据中心极限定理 (Central Limit Theorem)，当样本量 n >= 30 时，样本均值的分布趋向于正态分布。这满足了 t 检验的基本前提，使得推断结果具有较高的可靠性。
- 方差不齐处理: 在算法对比中，不同算法的稳定性（方差）往往不同。Welch's t-test 通过修正自由度，在两个样本方差不相等的情况下依然能保持较低的第 I 类错误率，比标准 t 检验更严谨。
- 假设检验逻辑: 
    * 零假设 (H0): IACO_FMO 与对比算法在某指标上的均值无显著差异。
    * 备择假设 (H1): 两者存在显著差异。
    * 显著性水平 (alpha): 设定为 0.05。
    * 结果判定: 当 P 值 < 0.05 时，拒绝零假设，认为 IACO_FMO 的性能改进在 95% 置信水平下是显著的。
    * 方向性判定 (重要): 本项目中所有指标（时间、长度、转弯、高度、得分）均为“越小越好”。
        - 若 h=1 且 MeanDiff < 0：表示 IACO_FMO 显著优于对比算法。
        - 若 h=1 且 MeanDiff > 0：表示 IACO_FMO 显著劣于对比算法。
        - 若 h=0：表示两者在统计学上无显著差异。

4. 文件说明
- resultX.xlsx: 原始实验数据，包含 30 次重复实验的每一条记录。
- Summary_resultX.xlsx: 
    * Sheet 'BasicStatistics': 汇总各算法的 Max/Min/Mean/Std。
    * Sheet 'T_Test_IACO_FMO': 记录 IACO_FMO 与其他算法对比的 P 值及显著性判定 (h=1 表示显著)。

