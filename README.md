# k-nn-scheduler

K1720 · 学习率计划 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

线性预热 + 余弦退火（Warmup + Cosine Annealing）学习率计划器，保证学习率严格位于 [min_lr, max_lr]。

## 架构与安装

根门面 [`nn_scheduler.k`](nn_scheduler.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import nn_scheduler;`：

```sh
k add kense-labs/k-nn-scheduler --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](nn_scheduler.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：当前训练步数、预热步数与总步数配置共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
