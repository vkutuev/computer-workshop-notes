include ../Common.mk

# Escape spaces in prerequisites such as "Untitled 1.png".
IMAGES := $(shell find images -type f ! -name 'stem-*.svg' | sed 's/ /\\ /g')

.PHONY: custom-pdf
$(RESULT_PDF) custom-pdf: $(ROOT_ASCIIDOC) $(CHAPTERS) $(THEME) $(IMAGES)
	$(ASCIIDOCTOR_PDF) \
		-r asciidoctor-mathematical \
		-a mathematical-format=svg \
		--theme $(THEME) \
		--out-file=$(if $(filter custom-pdf,$@),"$$COURSE_OUTPUT",'$@') '$<'
