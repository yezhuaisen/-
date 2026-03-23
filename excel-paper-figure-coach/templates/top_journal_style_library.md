# Top-Journal Figure Style Library (Reusable)

## 来源与证据（首轮检索沉淀）

以下条目来自 `citation-assistant` 首轮学术检索结果中与“科研图最佳实践”直接相关的高可用来源：
- Midway, 2020, *Patterns* — Principles of Effective Data Visualization
- Khasnabish et al., 2019, *JAMIA* — Best practices for data visualization
- Steenwyk & Rokas, 2021, *MRA* — ggpubfigs（色盲友好调色）
- Torres et al., 2025, *PLoS ONE* — biomedical figure quality scoring

说明：本库用于提炼“风格原则”，不复制具体已发表图内容。

---

## 通用风格规范（跨期刊）

### 1) 画布与导出
- 默认导出：600 dpi
- 单图建议：`width=7 in`, `height=5 in`
- 双栏宽图建议：`width=7.2 in`, `height=3.8~4.5 in`
- 输出优先：`tiff`（投稿）+ `pdf`（矢量留存）

### 2) 字体与层级
- 字体优先：Arial / Helvetica（跨平台兼容）
- 标题：11-12 pt；轴标题：10-11 pt；刻度：8.5-9.5 pt；图例：8.5-9.5 pt
- 避免装饰性字体；层级不超过 3 级

### 3) 线条与点
- 坐标轴线：0.35~0.5
- 主数据线：0.6~1.0
- 误差线：0.45~0.7
- 散点大小：1.8~2.8（按样本密度调）

### 4) 配色策略
- 首选色盲友好调色（Okabe-Ito / ggpubfigs 风格）
- 同一图中主色不超过 4-6 种
- 强调信息使用单一强调色，避免多重高饱和竞争
- 提供黑白可读性：形状/线型作为冗余编码

### 5) 网格与留白
- 背景白色
- 默认去除次要网格，仅保留必要主网格（浅灰）
- 面板边界简洁，避免厚重外框
- 图例优先顶部/右侧，尽量不遮挡数据

### 6) 统计表达
- 明确误差定义（SD/SE/CI）
- 小样本优先展示原始点 + 统计摘要（箱线/均值CI）
- 显著性标注简洁一致（避免堆叠星号污染）

---

## 图类型默认模板映射

- 比较（组间）：`boxplot + jitter`（优先）/ `violin + box` / `bar + CI`（仅聚合值）
- 趋势（时序）：`line + ribbon(CI)`
- 相关：`scatter + lm + CI`
- 分布：`histogram + density`
- 构成：`stacked bar`（谨慎）/ `100% stacked`（比例对比）

---

## 文献检索策略（每次任务执行）

每次任务都调用 citation-assistant 检索，再与本模板库融合：
1. 基于当次关键词检索 5-10 条高相关结果
2. 提炼“当次领域特有风格”并与本库通用规范合并
3. 输出当次风格参数（颜色、线宽、字号、图例、导出）

异常与保底：
- 若 API 限流或结果质量不足，保留本模板库作为保底方案
- 本库持续累积新证据，形成“实时检索 + 历史沉淀”双轨机制