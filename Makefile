
TOP=/home/pad/pfff
PDFS= $(TOP)/docs/manual/pfff.pdf \
  $(TOP)/docs/manual/OCaml.pdf \
  $(TOP)/docs/manual/Commons.pdf \
  $(TOP)/docs/manual/Parsing_php.pdf \
  $(TOP)/docs/manual/Analyze_php.pdf \
  $(TOP)/docs/manual/Treemap.pdf \
  $(TOP)/docs/manual/Visual.pdf \

all:
	cp $(TOP)/changes.txt Changes.org
	git commit -a -m"misc"
	git push

update_pdf:
	cp $(PDFS) .

update_all: update_pdf
	cp $(TOP)/changes.txt Changes.org

