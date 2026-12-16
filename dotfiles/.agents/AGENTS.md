## Language preference

Always reply in Chinese.

## MCP

- Use exa for web search (current information, news, facts).
- Use context7 to look up library and framework documentation.
- Use searchcode to search and analyze public git repositories.

## Python Environment Creat (uv + Arch + Btrfs)

### 1. Core Principle
*   **Engine**: Strictly use `uv` (Astral) instead of Conda/pip for package and environment management.
*   **Filesystem Context**: Local OS is **Arch Linux** using **Btrfs** filesystem. `uv` will use copy-on-write (CoW) / reflink mechanism. Creating multiple project environments shares the global cache (`~/.cache/uv`) and incurs **zero native storage overhead**. Do not worry about `.venv` size.
*   **Workflow Preference**: Prioritize the modern declarative **Project-based Workflow** (`uv run` / `uv add`) over standard environment activation to guarantee reproducibility.

### 2. Standard Project Initialization
When starting or managing a project, follow this sequence:

```fish
# 1. Initialize project and manifest (generates pyproject.toml)
uv init --bare

# 2. Pin specific local python interpreter (isolated from Arch rolling update)
uv venv --python 3.10
```

### 3. Deep Learning Project (For PyTorch)
Since PyTorch GPU wheels reside in standalone indexes, **always** append the following configuration to the bottom of `pyproject.toml` before installing heavy dependencies:

```toml
[[tool.uv.index]]
name = "pytorch-cu128"
url = "https://pytorch.org"
explicit = true

[tool.uv.sources]
torch = { index = "pytorch-cu128" }
torchvision = { index = "pytorch-cu128" }
torchaudio = { index = "pytorch-cu128" }
```

After modifying `pyproject.toml`, populate dependencies efficiently using:
```fish
uv add torch==2.9.1 torchvision==0.24.1 torchaudio==2.9.1
uv add numpy pandas scipy scikit-learn matplotlib
```

### 4. Agent Operational Runbooks
*   **Execution**: Prefer `uv run <script.py>` over `python <script.py>` for zero-activation convenience.
*   **Replication**: To replicate this exact ecosystem elsewhere, just copy `pyproject.toml` + `uv.lock` and execute `uv sync`.
*   **Housekeeping**: If the user asks to clean up abandoned packages, execute `uv cache prune` to purge unmatched cache artifacts.

