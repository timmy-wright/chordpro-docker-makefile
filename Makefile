.PHONY: all songbooks allpdfs

song_sources := $(filter-out %-title-page.chordpro.txt,$(wildcard *.chordpro.txt *.chordpro *.cho))
songbook_name = $(patsubst aa_%,%,$(basename $(notdir $(1))))
shared_layouts := $(wildcard base-layout.json layout.json)
shared_layout_args := $(foreach layout,$(shared_layouts),--config "$(layout)")

all: songbooks allpdfs

songbooks: $(patsubst %.list,%.pdf,$(wildcard *.list))

allpdfs: $(addsuffix .pdf,$(basename $(patsubst %.chordpro.txt,%.chordpro,$(song_sources))))

.SECONDEXPANSION:
%.pdf: %.list $$(call songbook_name,$$@)-layout.json $(shared_layouts) $$(wildcard $$(call songbook_name,$$@)-title-page.chordpro.txt) $(song_sources)
	@printf 'Rendering %s -> %s\n' "$<" "$@"
	@docker compose --progress quiet run --rm -T chordpro \
		$(shared_layout_args) \
		--config "$(call songbook_name,$@)-layout.json" \
		--filelist "$<" \
		--output "$@" \
		$(if $(wildcard $(call songbook_name,$@)-title-page.chordpro.txt),,--title "Songbook") \
		--toc

define render_song
	@printf 'Rendering %s -> %s\n' "$<" "$@"
	@docker compose --progress quiet run --rm -T chordpro "$<" \
		$(shared_layout_args) --output "$@"
endef

%.pdf: %.chordpro.txt $(shared_layouts) ; $(render_song)
%.pdf: %.chordpro     $(shared_layouts) ; $(render_song)
%.pdf: %.cho          $(shared_layouts) ; $(render_song)