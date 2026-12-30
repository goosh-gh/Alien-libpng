# Alien-libpng

`Alien::libpng` finds libpng for other Perl modules, or builds it.

- If pkg-config finds libpng on the system, that one is used.
- If not, libpng 1.6.59 is downloaded from GitHub, checked against a SHA-256
  digest, built, and installed in a private directory of the module. The build
  uses the zlib of `Alien::zlib`.

## Install

    perl Makefile.PL
    make
    make test
    make install

`ALIEN_INSTALL_TYPE=share` or `ALIEN_INSTALL_TYPE=system` in front of
`perl Makefile.PL` forces one of the two.

## License

Same terms as Perl itself. libpng has its own license.
