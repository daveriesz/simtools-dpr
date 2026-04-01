# all of these can be over-ridden on the "make" command line if they don't suit your environment.

CFLAGS=-O2 -Wall -Wshadow -Wextra -pedantic -Woverflow -Wstrict-overflow
BIN=/usr/local/bin
INSTALL=install
CC=gcc

#SUBDIRS=backup ckabstape cpytap dbtap mmdir mtdump ods2 rawcopy rawtap rstsflx sdsdump tpdump
SUBDIRS=backup ckabstape cpytap dbtap mmdir mtdump      rawcopy rawtap         sdsdump tpdump

.PHONY: all clean install uninstall

# Omitted: backup, ods2: need more complicated Makefiles.
all clean install uninstall:
	@$(foreach subdir,$(SUBDIRS),$(MAKE) -C $(subdir) $@ CFLAGS="$(CFLAGS)" BIN="$(BIN)" INSTALL="$(INSTALL)" CC="$(CC)";)
