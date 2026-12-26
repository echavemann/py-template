# py-template
My Python repo template. uv, ruff, ty, pytest, Makefile.

## Usage

Requires [uv](https://docs.astral.sh/uv/). Create a repo from this template, then rename the package (use an underscore name, e.g. `my_project`):

```sh
NAME=my_project
git mv src/template src/$NAME
sed -i "s/\btemplate\b/$NAME/g" pyproject.toml Makefile src/$NAME/*.py tests/*.py
uv lock
```

| command | |
| --- | --- |
| `make install` | sync the environment from `uv.lock` |
| `make run` | run the entry point |
| `make test` | pytest |
| `make check` | ruff lint, ruff format check, ty |
| `make fix` | autofix lint and formatting |
| `make clean` | remove the venv and caches |

Add dependencies with `uv add <pkg>`, or `uv add --dev <pkg>` for tooling.
