.PHONY: lint test clean

# Builds use Forge when it is on PATH (the buildlib forge tool installs it),
# and plain cargo otherwise.
CARGO ?= $(if $(shell command -v forge 2>/dev/null),forge,cargo)

ifeq ($(shell uname -s),Darwin)
LINT_EXCLUDE = --exclude x11-tests
endif

lint:
	CARGO_BUILD_WARNINGS=deny $(CARGO) check --workspace $(LINT_EXCLUDE) --all-targets

test:
	$(CARGO) test --workspace --all-features

clean:
	cargo clean
