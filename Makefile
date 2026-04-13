SHELL=bash

.PHONY: index.html

index.html: index.html.tmpl
	[[ -n ${URL} ]] || { >&2 echo "ERROR: Environment variable URL is not set"; exit 1; }
	sed "s#[$$]{url}#$(URL)#g" "$<" > "$@"

publish:
	git commit -am "Update URL" && git push

reset:
	URL=https://www.futureverse.org/talks.html make index.html


