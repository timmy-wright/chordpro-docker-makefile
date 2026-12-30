.PHONY: all songbooks allpdfs

song_sources := $(filter-out %-title-page.chordpro.txt,$(wildcard *.chordpro.txt))
songbook_name = $(patsubst aa_%,%,$(basename $(notdir $(1))))

all: songbooks allpdfs

songbooks: $(patsubst %.list,%.pdf,$(wildcard *.list))

allpdfs: $(patsubst %.chordpro.txt,%.pdf,$(song_sources))

.SECONDEXPANSION:
%.pdf: %.list $$(call songbook_name,$$@)-layout.json base-layout.json layout.json $$(wildcard $$(call songbook_name,$$@)-title-page.chordpro.txt) $(song_sources)
	@printf 'Rendering %s -> %s\n' "$<" "$@"
	@docker compose --progress quiet run --rm -T chordpro \
		--config base-layout.json \
		--config layout.json \
		--config "$(call songbook_name,$@)-layout.json" \
		--filelist "$<" \
		--output "$@" \
		$(if $(wildcard $(call songbook_name,$@)-title-page.chordpro.txt),,--title "Songbook") \
		--toc

define render_song
	@printf 'Rendering %s -> %s\n' "$<" "$@"
	@docker compose --progress quiet run --rm -T chordpro "$<" \
		--config base-layout.json --config layout.json --output "$@"
endef

%.pdf: %.chordpro.txt base-layout.json layout.json ; $(render_song)
%.pdf: %.chordpro     base-layout.json layout.json ; $(render_song)
%.pdf: %.cho          base-layout.json layout.json ; $(render_song)