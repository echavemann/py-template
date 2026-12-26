.PHONY: install
install:
	uv sync --locked

.PHONY: run
run:
	uv run template

.PHONY: test
test:
	uv run pytest

.PHONY: check
check:
	uv run ruff check
	uv run ruff format --check
	uv run ty check

.PHONY: fix
fix:
	uv run ruff check --fix
	uv run ruff format

.PHONY: clean
clean:
	rm -rf .venv .pytest_cache .ruff_cache dist
