# C2G 引导与使用手册

> 战略需求引擎：把 Concept / Pitch / Bet 物化成治理任务。

## 这是什么

C2G（Concept-to-Governance）把战略意图转成**可执行的治理任务**：
概念澄清 → 提案 → Bet 登记 → 任务物化，全程留痕并受门禁保护。

## 安装

```bash
uv sync
```

## 快速开始

```bash
uv run c2g --help
uv run c2g-mcp --help
```

## 命令参考

| 入口 | 用途 |
|---|---|
| `c2g` | 策略 ingress CLI |
| `c2g-mcp` | MCP 服务（Agent 调用） |

## 示例

- [`../examples/c2g_demo.sh`](../examples/c2g_demo.sh)

## 常见任务

| 想做 | 做法 |
|---|---|
| 把一个 Pitch 变成任务 | 走 `c2g` 的 ingress 流程（CLI 或 MCP） |
| 受治理地写状态 | 走 OMO/c2g broker，不手写 `.omo/` |

## 延伸阅读

- [README.md](../README.md) · [docs/API.md](API.md)
