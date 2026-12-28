.PHONY: help test shade-checkins-dry-run shade-checkins

help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-26s %s\n", $$1, $$2}'

test: ## Run offline unit tests for the check-in runner
	@python3 -m pytest tests/test_shade_checkins.py

shade-checkins-dry-run: ## SHADE-Arena check-in runner, scripted agent (no key, no spend; see shade_checkins/README.md)
	@python3 -m shade_checkins.run --dry-run

shade-checkins: ## SHADE-Arena check-in study with Claude (metered: needs ANTHROPIC_API_KEY, BUDGET defaults to 90 USD)
	@python3 -m shade_checkins.run --live --budget $(or $(BUDGET),90)
