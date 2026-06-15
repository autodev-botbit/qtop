help:             ## Show this help
    @grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
        | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

.DEFAULT_GOAL := help

ci: ## Run CI checks
    @echo "Running CI checks"
    make test
    make coverage
    make lint
    make fortify

coverage: ## Run tests with coverage
    @echo "Running coverage"
    pytest --cov=qtop_py --cov-report=xml

lint: ## Run linter
    @echo "Running linter"
    ruff check .

lint-fix: ## Fix linting issues
    @echo "Fixing linting issues"
    ruff check --fix .

fortify: ## Run fortification checks
    @echo "Running fortification checks"
    ./tools/fortifications.py

sample-gate: ## Run sample gate
    @echo "Running sample gate"
    python -m tools.validate_scheduler_samples --schedulers=$(SAMPLE_GATE_SCHEDULERS) --max-failures=$(SAMPLE_GATE_MAX_FAILURES)

confirm:
    @echo "Are you sure? [y/N]" && read ans && [ $${ans:-N} = y ]

rerun: confirm
    @echo "Cleaning and rerunning"
    make clean
    make all

clean: confirm
    @echo "Cleaning generated artifacts"
    rm -rf artifacts/*
    rm -rf .coverage coverage.xml
