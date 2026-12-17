# M0: Spike and setup

Goal of M0: one clip in, one JSON answer out, on both machines (Kaggle T4 and the Mac), with versions recorded.
This note grows as each M0 task lands.

## T01: repo scaffold (done)

### Decision: `src/` layout

Code lives in `src/linesight/`, tests in `tests/`, and the package is imported as `linesight.*`
(for example `linesight.core.video.decode`).

**Why:** with a flat layout, running `pytest` from the repo root puts the root on `sys.path`, so tests
import the source folder directly. They can pass even when the installed package is broken or
missing files. With `src/`, the only importable `linesight` is the one uv installed into `.venv`,
so the tests check what a user actually gets from `pip install`.

Subpackages are added with the milestone that needs them, not ahead of time. Today: `core/`, `eval/`.

### Tooling

| Tool | Version | Role |
|---|---|---|
| Python | 3.14.7 | interpreter (pinned in `.python-version`) |
| uv | 0.12.19 | env, lockfile, build backend (`uv_build`) |
| ruff | 0.17.7 | lint (`E F I UP B`) and format, line length 100 |
| mypy | 2.5.0 | type checks, `strict = true`, on `src` and `tests` |
| pytest | 9.2.0 | tests, `testpaths = ["tests"]` |
| pre-commit | 4.7.0 | runs `ruff-check --fix` and `ruff-format` on every commit |
| just | 1.59.0 | task runner |

Machine: Apple M5, 16 GB unified memory, macOS 26.7.3.

`just check` runs lint, format check, mypy and pytest; it is the same gate CI will run (M7).
The pre-commit hook pins ruff `v0.17.7`, the same version as the dev dependency, so the hook and
`just lint` never disagree on formatting.

### Checks that passed

- `just check` is green: 4 files type-checked, 1 test passed.
- Strict mode bites: adding `x: int = "a"` made mypy fail with an `[assignment]` error.

### Mistakes made and fixed (useful in interviews)

- Folder named `test/` instead of `tests/`: ruff failed with `E902 No such file or directory`.
- Test file named `import.py`: pytest only collects `test_*.py`, so it would have been skipped
  silently and "no tests ran" would have looked like a pass.
- Package markers named `init.py` instead of `__init__.py`: the folders would not be packages.
- `__pycache__/*.pyc` files were about to be committed: caught by a dry-run `git add -A -n`
  before the first commit, fixed with `.gitignore`.

### Repo hygiene

The repo is public from day one, so the commit history shows how the project was built.
`.gitignore` keeps out:

- datasets and weights (`data/`, `models/`, `*.mp4`, `*.safetensors`, `*.mlpackage`):
  Assembly101 and MVTec AD 2 licences do not allow redistribution;
- secrets (`.env`, `.env.*`, `kaggle.json`).

## Open question before T02/T03

Python is pinned to 3.14. Kaggle notebooks and several ML wheels (vLLM, MLX-VLM, coremltools)
may lag behind the newest Python. Check each install in T02/T03; if one has no 3.14 wheel,
drop `requires-python` and `.python-version` to the newest version all of them support, and
record that here.

## Still to do in M0

- T02: vLLM serves Qwen3-VL-2B on a Kaggle T4 (fallbacks: SGLang, then Transformers).
- T03: MLX-VLM runs 4-bit Qwen3-VL-2B on the Mac (one image, one short video).
- T04: Assembly101 access and download (~30 sequences, one fixed view, mistake CSVs); MVTec AD 2, two categories.
- T05: smoke script, one clip in, one JSON answer out on both machines; versions logged.
