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

.PHONY: all dcb run web web-serve clean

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

clean:
	rm -rf $(CACHE)
	rm -rf web/bgdi.js web/bgdi.wasm web/bgdi.data web/ZeldaR.dcb web/images web/sounds web/.assets.stamp
