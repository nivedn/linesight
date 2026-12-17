# LineSight

> **Work in progress.** Currently on milestone **M0 (setup)**. Numbers and the demo arrive as each milestone lands.

LineSight is a video-intelligence system for a factory line. It watches assembly video and
inspection images with a small vision-language model and answers three questions:

- **Assembly verification:** was a step done, skipped or done wrong, and when?
- **Visual inspection:** does this part have a defect?
- **Search:** find the clips where something happened ("a wheel was attached").

The same pipeline runs in two places, and the project measures the trade-off between them:

- **Cloud:** vLLM on an NVIDIA T4, with prefix caching, batching and 4-bit AWQ.
- **Edge:** Apple Silicon, with MLX and a Core ML vision encoder.

Every optimization is judged by one report: task quality (precision, recall, F1 against labelled
data) next to latency, memory and cost per video hour.

## Status

| Milestone | What | State |
|---|---|---|
| M0 | Spike and setup | in progress: repo scaffold done |
| M1 | Baseline pipeline and eval | |
| M2 | Profile the full path | |
| M3 | Cloud optimization | |
| M4 | Edge on Apple Silicon | |
| M5 | Search | |
| M6 | Agent over MCP, with permissions, sandbox and an injection test suite | |
| M7 | Service, dashboards and CI regression gate | |
| M8 | Demo and write-ups | |

Design notes for each milestone are in [`docs/`](docs/).

## Development

Needs [uv](https://docs.astral.sh/uv/) and [just](https://just.systems/).

```bash
uv sync                     # create .venv and install dev tools
uv run pre-commit install   # lint and format on every commit
just check                  # ruff, mypy --strict, pytest
```

## Layout

```
src/linesight/   the package (core/, eval/ so far; more arrive with their milestones)
tests/           pytest suite
docs/            one design note per milestone
```

## Data and models

Datasets and model weights are never committed. You download them yourself, under their own
licences:

- [Assembly101](https://assembly-101.github.io/) (Sener et al., CVPR 2022), CC BY-NC 4.0.
- [MVTec AD 2](https://www.mvtec.com/company/research/datasets/mvtec-ad-2), CC BY-NC-SA 4.0.
- Models: Qwen3-VL-2B, Apple FastVLM, SigLIP 2 (open weights).

Both datasets are non-commercial; this is a portfolio project.
