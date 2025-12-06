#include <stdarg.h>
#include <stdio.h>

#define NANOPRINTF_USE_FIELD_WIDTH_FORMAT_SPECIFIERS 1
#define NANOPRINTF_USE_PRECISION_FORMAT_SPECIFIERS 1
#define NANOPRINTF_USE_LARGE_FORMAT_SPECIFIERS 1
#define NANOPRINTF_USE_SMALL_FORMAT_SPECIFIERS 1
#define NANOPRINTF_USE_FLOAT_FORMAT_SPECIFIERS 1
#define NANOPRINTF_USE_BINARY_FORMAT_SPECIFIERS 1
#define NANOPRINTF_USE_WRITEBACK_FORMAT_SPECIFIERS 0

#define NANOPRINTF_IMPLEMENTATION
#include "nanoprintf.h"

static void putc_fn(int c, void *ctx) {
  fputc(c, (FILE *)ctx);
}

int vfprintf(FILE *restrict stream, const char *restrict format, va_list arg) {
  return npf_vpprintf(putc_fn, stream, format, arg);
}

int vsnprintf(char *restrict s, size_t n, const char *restrict format, va_list arg) {
  return npf_vsnprintf(s, n, format, arg);
}

// the rest of the printfs use one of the two functions above, so they should be good
