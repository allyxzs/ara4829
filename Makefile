CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4829-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4829 demo
grafico:
	./bin/ara4829 grafico assets/grafico.svg
serve:
	./bin/ara4829 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4829 demo
	./bin/ara4829 grafico /tmp/ara4829-grafico.svg
	diff assets/grafico.svg /tmp/ara4829-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4829-bin
clean:
	rm -f bin/ara4829-bin
