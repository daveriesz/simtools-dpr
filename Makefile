# all of these can be over-ridden on the "make" command line if they don't suit your environment.

CFLAGS=-O2 -Wall -Wshadow -Wextra -pedantic -Woverflow -Wstrict-overflow -Wno-unused-result
BIN=/usr/local/bin
MAN=/usr/local/man
INSTALL=install
CC=gcc

SUBDIRS=config11 converters crossassemblers extracters

.PHONY: all clean install uninstall

# Omitted: putr: has no sources.
all clean install uninstall:
	@$(foreach subdir,$(SUBDIRS),$(MAKE) -C $(subdir) $@ CFLAGS="$(CFLAGS)" BIN="$(BIN)" MAN="$(MAN)" INSTALL="$(INSTALL)" CC="$(CC)";)
