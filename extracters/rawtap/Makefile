# all of these can be over-ridden on the "make" command line if don't suit
# your environment
TOOL=rawtap
CFLAGS=-O2 -Wall -Wshadow -Wextra -pedantic -Woverflow -Wstrict-overflow
BIN=/usr/local/bin
INSTALL=install
CC=gcc

all: $(TOOL)

$(TOOL): $(TOOL).c tapeio.c tapeio.h tap.h defs.h
	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $(TOOL) $(TOOL).c tapeio.c $(LDLIBS)

.PHONY: clean install uninstall

clean:
	rm -f $(TOOL)

install: $(TOOL)
	$(INSTALL) -p -m u=rwx,g=rx,o=rx $(TOOL) -D -t $(BIN)

uninstall:
	rm -f $(BIN)/$(TOOL)
