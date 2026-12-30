ifdef BUILD_DIR
OUTPUT_FLAGS = -outputdir "$(BUILD_DIR)" -o "$(BUILD_DIR)/hsnara"
else
OUTPUT_FLAGS = -o hsnara
endif

.PHONY: build
build:
	ghc -no-keep-hi-files -no-keep-o-files --make src/Main.hs -isrc $(OUTPUT_FLAGS)
