set windows-shell := ["powershell.exe", "-NoLogo", "-NoProfile", "-Command"]

install:
    vx uv sync --extra core --extra test

test:
    vx uv run --extra core --extra test python -m pytest tests -v

lint:
    vx uvx ruff check python tests examples tools
    vx uvx ruff format --check python tests examples tools

format:
    vx uvx ruff check --fix python tests examples tools
    vx uvx ruff format python tests examples tools

check-example:
    vx uvx ruff check examples tests/test_native_tool_client.py
    vx uvx ruff format --check examples tests/test_native_tool_client.py
    vx uv run --extra core --extra test python -m pytest tests/test_native_tool_client.py -v

format-example:
    vx uvx ruff check --fix examples tests/test_native_tool_client.py
    vx uvx ruff format examples tests/test_native_tool_client.py

check: lint test

build:
    vx uv build --out-dir dist

test-py37:
    vx uv run --python 3.7 --extra core --extra test python -m pytest tests -v

test-core core python:
    vx uv run --python {{python}} --extra core --extra test --with "dcc-mcp-core=={{core}}" python -m pytest tests -v

# Resolve only the wheel and published dependencies; no editable project install.
test-wheel wheel core="0.20.41" python="3.11":
    vx uv run --isolated --no-project --python {{python}} --with "{{wheel}}" --with "dcc-mcp-core=={{core}}" --with pytest --with requests --with pytest-timeout python tools/check_wheel.py --tests tests
