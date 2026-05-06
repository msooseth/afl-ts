CFLAGS  ?= -O3 -funroll-loops -fPIC -Wall -Wextra

# In-tree tree-sitter (git submodule of the parent repo). Override TS_DIR
# only if you want to build standalone against an external checkout.
TS_DIR   ?= ../tree-sitter
AFL_DIR  ?= ../AFLplusplus
TSCFLAGS  = -I$(TS_DIR)/lib/include -I$(TS_DIR)/lib/src

all: libts.so

libts.so: ts.c $(TS_DIR)/lib/src/lib.c
	$(CC) $(CFLAGS) -shared \
	  -I$(AFL_DIR)/include $(TSCFLAGS) \
	  ts.c $(TS_DIR)/lib/src/lib.c \
	  -ldl \
	  -o $@

clean:
	rm -f libts.so *.o *~ core
