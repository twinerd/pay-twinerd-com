PROJECT_SSOT_SRC ?= /home/tom/github/wellmanifest/project-ssot/src

.PHONY: validate test publish check

validate:
	@if [ -d "$(PROJECT_SSOT_SRC)" ]; then PYTHONPATH="$(PROJECT_SSOT_SRC)" python3 -m project_ssot validate ssot/project.ssot.json; \
	else python3 -m json.tool ssot/project.ssot.json >/dev/null && echo "project_ssot is not available here: checked JSON syntax only"; fi
	for f in app/lib/*.php app/public/*.php; do php -l "$$f"; done

test: validate
	php tests/test_channel.php

publish:
	bash deploy/publish-plesk.sh

check: test
	wellman check
