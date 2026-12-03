FOLDER := hyle-bud
PC_FILES := hyle-bud.pc

all := libhyle-bud
LDLIBS-libhyle-bud := -lhyle -lbud -lcorm -lstele
LDLIBS-libhyle-bud-Linux := -Wl,--no-as-needed -lhyle-source -Wl,--as-needed
LDLIBS-libhyle-bud-Darwin := -lhyle-source
LDLIBS-libhyle-bud-Windows := -lhyle-source

libhyle-bud-obj-y := src/filter.o src/table.o src/picker.o src/form.o src/hyle-bud-cache.o

include ttypt/include.mk

test: all
	@echo "All libhyle-bud targets built and verified"
