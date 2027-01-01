.PHONY: all test lint serve verify
all: ; python run_all.py
test: ; pytest -q
lint: ; ruff check src tests scripts tools run_all.py
serve: ; python -m http.server -d docs 8000
verify: ; python scripts/verify_mobile.py
