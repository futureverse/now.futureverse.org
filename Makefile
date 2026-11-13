SHELL=bash

## Optional: redirect not before this timestamp, e.g. FROM="2026-11-24T22:50+01:00"
## (without an offset, it is the visitor's local time); empty = immediately
FROM ?=

.PHONY: index.html help publish reset

index.html: index.html.tmpl
	[[ -n ${URL} ]] || { >&2 echo "ERROR: Environment variable URL is not set"; exit 1; }
	url64=$$(printf "%s" "$(URL)" | base64 | tr -d "\n"); \
	sed -e "s#[$$]{url64}#$${url64}#g" -e "s#[$$]{from}#$(FROM)#g" "$<" > "$@"

publish:
	git commit -am "Update URL" && git push

reset:
	URL=https://www.futureverse.org/talks.html make index.html

help:
	@echo "Usage: make <target>"
	@echo ""
	@echo "Targets:"
	@echo "  index.html  Generate index.html from index.html.tmpl"
	@echo "  publish     Commit and push changes"
	@echo "  reset       Redirect to https://www.futureverse.org/talks.html"
	@echo "  help        Show this help"
	@echo ""
	@echo "Environment variables:"
	@echo "  URL         (required) The URL to redirect to"
	@echo "  FROM        (optional) Redirect only from this timestamp onward,"
	@echo "              and do not show the URL on the page before then."
	@echo "              Include a UTC offset, otherwise it is the visitor's"
	@echo "              local time. If empty, redirect immediately"
	@echo ""
	@echo "Examples:"
	@echo "  ## Redirect immediately"
	@echo "  URL=https://example.org/talk make index.html"
	@echo ""
	@echo "  ## Redirect from 22:50 Central European Time (UTC+01)"
	@echo "  URL=https://example.org/talk FROM=\"2026-11-24T22:50+01:00\" make index.html"
	@echo ""
	@echo "  ## Redirect from 09:00 US Pacific Daylight Time (UTC-07)"
	@echo "  URL=https://example.org/talk FROM=\"2026-07-08T09:00-07:00\" make index.html"
	@echo ""
	@echo "  ## Redirect from 14:00 UTC"
	@echo "  URL=https://example.org/talk FROM=\"2026-11-24T14:00Z\" make index.html"
	@echo ""
	@echo "  ## Go back to the default redirect, then publish"
	@echo "  make reset && make publish"


