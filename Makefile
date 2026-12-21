CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3432-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3432 demo
grafico:
	./bin/ara3432 grafico assets/grafico.svg
serve:
	./bin/ara3432 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3432 demo
	./bin/ara3432 grafico /tmp/ara3432-grafico.svg
	diff assets/grafico.svg /tmp/ara3432-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3432-bin
clean:
	rm -f bin/ara3432-bin
