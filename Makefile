VERSION ?= 1.0.7
WEB_PORT ?= 8080
WASMTIME ?= wasmtime
BGDC ?= bgdc
BGDI ?= bgdi

CACHE := build/bennugd-web
ZIP_NAME := bennugd64-$(VERSION)-web-wasm32-static.zip
ZIP := $(CACHE)/$(ZIP_NAME)
SRC := $(CACHE)/bennugd64-$(VERSION)-web-wasm32-static
URL := https://github.com/humbertodias/BennuGD64/releases/download/$(VERSION)/$(ZIP_NAME)

PRG := ZeldaR.prg OverWorldManager.prg OverWorldAnimaciones.prg MCR(Z).prg Link.prg Grafico.prg

SWITCH_CACHE := build/bennugd-switch
SWITCH_NRO := switch/bennugd64.nro
SWITCH_RELEASES := https://github.com/humbertodias/BennuGD64/releases

.PHONY: all dcb run web web-serve switch clean

all: dcb

dcb: ZeldaR.dcb

ZeldaR.dcb: $(PRG)
	$(BGDC) -o ZeldaR.dcb ZeldaR.prg

run: ZeldaR.dcb
	$(BGDI) ZeldaR.dcb

web: web/bgdi.js web/bgdi.wasm web/bgdi.data web/ZeldaR.dcb web/.assets.stamp

$(ZIP):
	mkdir -p $(CACHE)
	curl -fL --retry 3 -o $(ZIP).partial $(URL)
	mv $(ZIP).partial $(ZIP)

$(SRC)/bgdi.js $(SRC)/bgdi.wasm $(SRC)/bgdi.data $(SRC)/bgdc.wasm: $(ZIP)
	unzip -qo $(ZIP) -d $(CACHE)
	touch $(SRC)/bgdi.js $(SRC)/bgdi.wasm $(SRC)/bgdi.data $(SRC)/bgdc.wasm

web/bgdi.js web/bgdi.wasm web/bgdi.data: $(SRC)/bgdi.js $(SRC)/bgdi.wasm $(SRC)/bgdi.data
	mkdir -p web
	cp $(SRC)/bgdi.js $(SRC)/bgdi.wasm $(SRC)/bgdi.data web/

web/ZeldaR.dcb: $(PRG) $(SRC)/bgdc.wasm
	@command -v $(WASMTIME) >/dev/null || { echo "wasmtime is required to run bgdc.wasm"; exit 1; }
	mkdir -p web
	$(WASMTIME) run --dir=. $(SRC)/bgdc.wasm -- -o web/ZeldaR.dcb ZeldaR.prg

web/.assets.stamp: images/overworld.fpg images/link.fpg sounds/overworld_nes_intro.ogg sounds/overworld_nes_loop.ogg sounds/overworld_snes_intro.ogg sounds/overworld_snes_loop.ogg
	mkdir -p web/images web/sounds
	cp images/overworld.fpg images/link.fpg web/images/
	cp sounds/overworld_nes_intro.ogg sounds/overworld_nes_loop.ogg sounds/overworld_snes_intro.ogg sounds/overworld_snes_loop.ogg web/sounds/
	touch $@

web-serve: web
	@test -f web/index.html && test -f web/bgdi.js && test -f web/bgdi.wasm && test -f web/ZeldaR.dcb || { echo "run make web first"; exit 1; }
	python3 -m http.server -d web $(WEB_PORT)

switch: ZeldaR.dcb images/overworld.fpg images/link.fpg sounds/overworld_nes_intro.ogg sounds/overworld_nes_loop.ogg sounds/overworld_snes_intro.ogg sounds/overworld_snes_loop.ogg
	mkdir -p $(SWITCH_CACHE)
	url=$$(curl -fsSL -o /dev/null -w '%{url_effective}' $(SWITCH_RELEASES)/latest); \
	tag=$${url##*/}; \
	test -n "$$tag" && test "$$tag" != "latest" || { echo "could not resolve the latest BennuGD64 release"; exit 1; }; \
	echo "BennuGD64 $$tag"; \
	zip=$(SWITCH_CACHE)/bennugd64-$$tag-switch-aarch64-static.zip; \
	src=$(SWITCH_CACHE)/bennugd64-$$tag-switch-aarch64-static; \
	if [ ! -f $$zip ]; then \
		curl -fL --retry 3 -o $$zip.partial $(SWITCH_RELEASES)/download/$$tag/bennugd64-$$tag-switch-aarch64-static.zip; \
		mv $$zip.partial $$zip; \
	fi; \
	if [ ! -f $$src/bennugd64.nro ] || [ ! -f $$src/repack.py ]; then \
		rm -rf $$src; \
		unzip -qo $$zip -d $(SWITCH_CACHE); \
	fi; \
	test -f $$src/repack.py || { echo "BennuGD64 $$tag switch archive has no repack.py"; exit 1; }; \
	mkdir -p switch; \
	python3 $$src/repack.py $$src/bennugd64.nro images sounds -o $(SWITCH_NRO) --title "Zelda Remade" --dcb ZeldaR.dcb

clean:
	rm -rf $(CACHE) $(SWITCH_CACHE)
	rm -rf web/bgdi.js web/bgdi.wasm web/bgdi.data web/ZeldaR.dcb web/images web/sounds web/.assets.stamp
	rm -f $(SWITCH_NRO)
