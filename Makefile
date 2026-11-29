# dlss5-steam-launcher — verification entry points.
# The harness (test-dlss5-launcher.sh) is the project's test gate: it checks
# syntax, shellcheck, the ini/vdf/pin/scan helpers, and end-to-end deploys
# against fake Steam + Epic trees using the real pinned components.
.PHONY: test lint check

test:
	bash test-dlss5-launcher.sh

lint:
	bash -n dlss5-steam-launcher.sh
	bash -n install-tray.sh
	@if command -v shellcheck >/dev/null 2>&1; then \
		shellcheck -S warning dlss5-steam-launcher.sh install-tray.sh; \
	else echo "shellcheck not installed - skipped (advisory, as in test-dlss5-launcher.sh)"; fi

check: lint test
