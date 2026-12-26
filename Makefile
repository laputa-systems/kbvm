.PHONY: lint test clean

ifeq ($(shell uname -s),Darwin)
LINT_EXCLUDE = --exclude x11-tests
endif

lint:
	CARGO_BUILD_WARNINGS=deny cargo check --workspace $(LINT_EXCLUDE) --all-targets

test:
	cargo test --workspace --all-features

clean:
	cargo clean
