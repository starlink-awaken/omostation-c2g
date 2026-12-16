# AGENTS.md — C2G

    > Scope: project-local developer guide for `c2g`.
    > Workspace rules live in [`https://github.com/starlink-awaken/omostation/blob/main/AGENTS.md`](https://github.com/starlink-awaken/omostation/blob/main/AGENTS.md); project metadata lives in [`https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml`](https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml).

    ## Role

    - Layer: X
    - Stack: Python / uv
    - Responsibility: 战略需求引擎：Concept/Pitch/Bet 到治理任务

    Do not copy volatile facts such as test counts, tool counts, service counts, ports, or current health into this file.

    ## Before Editing

    1. Read this file and [`CLAUDE.md`](CLAUDE.md) when it exists.
    2. Check `git status --short` inside this project and at the workspace root.
    3. Read the specific source or tests you are about to change.
    4. Prefer project-local commands and targeted tests.

    ## Commands

    ```bash
    uv sync
uv run pytest "tests/" -q
uv run ruff check "src/"
    ```

    ## Key Files

    - `src/c2g/`
- `pitches/`
- `bets.json`
- `tasks.json`

    ## Gotchas

    - `向 .omo 物化任务必须走 c2g/omo broker，禁止手写 planned task。`
- Pitch frontmatter 是契约，改格式要同步解析器和测试。

    ## Verification

    - Documentation-only changes: run `uv run --with "pyyaml" python "https://github.com/starlink-awaken/omostation/blob/main/bin/ssot/doc-ssot-lint.py" --json` from this project or from the workspace root.
    - Code changes: run the narrowest relevant project test first, then broaden if shared contracts changed.
    - Cross-layer behavior: verify the caller and the callee, not just the touched module.

    ## SSOT Pointers

    - Workspace architecture: [`https://github.com/starlink-awaken/omostation/blob/main/ARCHITECTURE.md`](https://github.com/starlink-awaken/omostation/blob/main/ARCHITECTURE.md)
    - Layer index: [`https://github.com/starlink-awaken/omostation/blob/main/LAYER-INDEX.md`](https://github.com/starlink-awaken/omostation/blob/main/LAYER-INDEX.md)
    - Project metadata: [`https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml`](https://github.com/starlink-awaken/omostation/blob/main/docs/project-registry.yaml)
    - Runtime state: [`https://github.com/starlink-awaken/omostation/blob/main/.omo/state/system.yaml`](https://github.com/starlink-awaken/omostation/blob/main/.omo/state/system.yaml)
    - System index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/SYSTEM-INDEX.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/SYSTEM-INDEX.md) — 统一导航入口
    - Projects index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-PROJECTS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-PROJECTS.md) — 项目索引
    - Tools index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-TOOLS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-TOOLS.md) — 工具索引
    - Knowledge index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-KNOWLEDGE.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-KNOWLEDGE.md) — 知识索引
    - Agents index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-AGENTS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-AGENTS.md) — Agent索引
    - System index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/SYSTEM-INDEX.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/SYSTEM-INDEX.md) — 统一导航入口
    - Projects index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-PROJECTS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-PROJECTS.md) — 项目索引
    - Tools index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-TOOLS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-TOOLS.md) — 工具索引
    - Knowledge index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-KNOWLEDGE.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-KNOWLEDGE.md) — 知识索引
    - Agents index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-AGENTS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-AGENTS.md) — Agent索引
