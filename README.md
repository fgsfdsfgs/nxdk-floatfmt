# nxdk-floatfmt

This is a shim to add floating point printing/parsing capabilities to NXDK's `printf`/`scanf`/etc.

It uses [nanoprintf](https://github.com/charlesnicholson/nanoprintf) for the printing part and [this strtod implementation](https://gist.github.com/mattn/1890186) for the scanning part.
`strtod`, `strtof` and `strtold` are also provided.

Scanning is probably fairly imprecise and it might not support values like `nan` or `inf`,
but it works well enough for most purposes.

## How to use

If you're using NXDK's Makefile system, just include the provided `config_floatfmt.make` file and change your `CFLAGS`/`LDFLAGS` like so:
```
FLOATFMT_DIR := path/to/nxdk-floatfmt
include $(NXDK_DIR)/Makefile
include $(FLOATFMT_DIR)/config_floatfmt.make
...
main.exe: LDFLAGS += $(FLOATFMT_LDFLAGS)
main.exe: $(FLOATFMT_LIB)
```

If you're using a different build system, compile this into a library and add it *before* NXDK/pdclib in your linking order.
You might need to rename the original NXDK/pdclib functions, for example by doing something like this:
```
$(NXDK_DIR)/lib/xboxrt/libc_extensions/stdlib_ext_.obj: CFLAGS += -Dstrtod=__libc_strtod -Dstrtof=__libc_strtof -Dstrtold=__libc_strtold
$(NXDK_DIR)/lib/pdclib/functions/_PDCLIB/_PDCLIB_scan.c: CFLAGS += -D_PDCLIB_scan=__libc_PDCLIB_scan
$(NXDK_DIR)/lib/pdclib/functions/stdio/vfprintf.c: CFLAGS += -Dvfprintf=__libc_vfprintf
$(NXDK_DIR)/lib/pdclib/functions/stdio/vsnprintf.c: CFLAGS += -Dvsnprintf=__libc_vsnprintf
```
