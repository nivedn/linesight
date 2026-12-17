# list recipes
default:
    @just --list

# ruff lint + format check
lint: 
  uv run ruff check src tests 
  uv run ruff format --check src tests

# strict mypy on src and tests
typecheck: 
  uv run mypy src tests

# run the pytest suite
test: 
  uv run pytest -q

# everything CI runs: lint, typecheck, test
check: lint typecheck test

