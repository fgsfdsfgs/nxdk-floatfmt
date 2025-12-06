FLOATFMT_PATH := $(realpath $(lastword $(MAKEFILE_LIST)))
FLOATFMT_DIR := $(dir $(FLOATFMT_PATH))

FLOATFMT_LIB ?= $(FLOATFMT_DIR)/libfloatfmt.lib

FLOATFMT_SRCS := $(wildcard $(FLOATFMT_DIR)/src/*.c)

LOCAL_CFLAGS := -I$(FLOATFMT_DIR)/extern/nanoprintf

FLOATFMT_LDFLAGS := $(FLOATFMT_LIB)

FLOATFMT_OBJS = $(addsuffix .obj, $(basename $(FLOATFMT_SRCS)))
FLOATFMT_DEPS = $(addsuffix .d, $(FLOATFMT_SRCS))

$(FLOATFMT_LIB): CFLAGS += $(LOCAL_CFLAGS)
$(FLOATFMT_LIB): CXXFLAGS += $(LOCAL_CFLAGS)
$(FLOATFMT_LIB): $(FLOATFMT_OBJS)

# rename og symbols just in case, if we're compiling NXDK at the same time
ifneq ($(NXDK_DIR),)
$(NXDK_DIR)/lib/xboxrt/libc_extensions/stdlib_ext_.obj: CFLAGS += -Dstrtod=__libc_strtod -Dstrtof=__libc_strtof -Dstrtold=__libc_strtold
$(NXDK_DIR)/lib/pdclib/functions/_PDCLIB/_PDCLIB_scan.c: CFLAGS += -D_PDCLIB_scan=__libc_PDCLIB_scan
$(NXDK_DIR)/lib/pdclib/functions/stdio/vfprintf.c: CFLAGS += -Dvfprintf=__libc_vfprintf
$(NXDK_DIR)/lib/pdclib/functions/stdio/vsnprintf.c: CFLAGS += -Dvsnprintf=__libc_vsnprintf
endif

CLEANRULES += clean-floatfmt

.PHONY: clean-floatfmt
clean-floatfmt:
	$(VE)rm -f $(FLOATFMT_OBJS) $(FLOATFMT_LIB) $(FLOATFMT_DEPS)

clean: clean-floatfmt
