DESTDIR?=/usr/share
# for legacy Plymouth
# DESTDIR=/lib

install:
	mkdir -p $(DESTDIR)/plymouth/themes
	cp -r nibar $(DESTDIR)/plymouth/themes

uninstall:
	rm -rf "$(DESTDIR)/plymouth/themes/nibar"

preview:
	plymouthd
	plymouth show-splash
	plymouth ask-for-password --prompt="Enter something:"
	plymouth quit
