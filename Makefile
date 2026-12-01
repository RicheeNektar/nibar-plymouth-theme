
DEST_DIR ?= /usr/share
THEME_DIR = $(DEST_DIR)/plymouth/themes/nibar

install:
	mkdir -p $(DEST_DIR)/plymouth/themes
	[ -d "$(THEME_DIR)" ] && mv "$(THEME_DIR)" "$(THEME_DIR).old"
	cp -r nibar $(DEST_DIR)/plymouth/themes

uninstall:
	rm -rf "$(THEME_DIR)"
	[ -d "$(THEME_DIR).old" ] && mv "$(THEME_DIR).old" "$(THEME_DIR)"

reinstall: uninstall install

preview:
	plymouthd --debug --mode=boot
	plymouth show-splash
	sleep 1
	plymouth ask-for-password --prompt="Enter something:" > /dev/null
	sleep 1
	plymouth display-message --text="Test"
	sleep 1
	plymouth quit
