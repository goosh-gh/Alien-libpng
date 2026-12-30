use strict;
use warnings;
use Test::More;
use Test::Alien;
use Alien::libpng;

alien_ok 'Alien::libpng';
diag 'install type: ', Alien::libpng->install_type,
    ', libpng ', Alien::libpng->version;

# writes a 2x2 image to memory, so that zlib has to be linked as well
my $xs = do { local $/; <DATA> };
xs_ok $xs, with_subtest {
    my ($mod) = @_;
    cmp_ok $mod->version_number, '>=', 10000, 'png_access_version_number';
    my $png = $mod->encode;
    is substr($png, 0, 8), "\x89PNG\r\n\x1a\n", 'PNG signature';
    like $png, qr/IDAT.*IEND/s, 'has IDAT and IEND';
};

done_testing;

__DATA__
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"
#include <png.h>

static void to_sv(png_structp p, png_bytep data, png_size_t n)
{
    dTHX;
    sv_catpvn((SV *)png_get_io_ptr(p), (char *)data, n);
}
static void no_flush(png_structp p) { (void)p; }

MODULE = TA_MODULE PACKAGE = TA_MODULE

unsigned long
version_number(klass)
    const char *klass
  CODE:
    (void)klass;
    RETVAL = (unsigned long)png_access_version_number();
  OUTPUT:
    RETVAL

SV *
encode(klass)
    const char *klass
  PREINIT:
    png_structp p;
    png_infop info;
    png_byte row[2] = { 0, 255 };
  CODE:
    (void)klass;
    RETVAL = newSVpvn("", 0);
    p = png_create_write_struct(PNG_LIBPNG_VER_STRING, NULL, NULL, NULL);
    if (!p) croak("png_create_write_struct failed");
    info = png_create_info_struct(p);
    if (!info || setjmp(png_jmpbuf(p))) {
        png_destroy_write_struct(&p, &info);
        croak("libpng error");
    }
    png_set_write_fn(p, RETVAL, to_sv, no_flush);
    png_set_IHDR(p, info, 2, 2, 8, PNG_COLOR_TYPE_GRAY, PNG_INTERLACE_NONE,
                 PNG_COMPRESSION_TYPE_DEFAULT, PNG_FILTER_TYPE_DEFAULT);
    png_write_info(p, info);
    png_write_row(p, row);
    png_write_row(p, row);
    png_write_end(p, info);
    png_destroy_write_struct(&p, &info);
  OUTPUT:
    RETVAL
