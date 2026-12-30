package Alien::libpng;

use strict;
use warnings;
use base qw(Alien::Base);

our $VERSION = '0.01';

1;

__END__

=head1 NAME

Alien::libpng - find or build libpng, the PNG reference library

=head1 SYNOPSIS

In F<Makefile.PL>:

  use ExtUtils::MakeMaker;
  use Alien::Base::Wrapper ();

  WriteMakefile(
      NAME => 'My::XS',
      CONFIGURE_REQUIRES => {
          'Alien::Base::Wrapper' => 0,
          'Alien::libpng'        => 0,
      },
      Alien::Base::Wrapper->new('Alien::libpng')->mm_args,
  );

Or take the flags directly:

  use Alien::libpng;
  my $cflags = Alien::libpng->cflags;
  my $libs   = Alien::libpng->libs;

=head1 DESCRIPTION

This distribution makes libpng available to other Perl modules. If
pkg-config finds libpng on the system, that one is used. If not, libpng
1.6.59 is downloaded from its GitHub repository, checked against a SHA-256
digest, built, and installed in a private directory of this module. The
build uses the zlib of L<Alien::zlib>.

Set the environment variable C<ALIEN_INSTALL_TYPE> to C<share> or C<system>
when installing to force one of the two.

The methods are those of L<Alien::Base>.

=head1 SEE ALSO

L<Alien::Base>, L<Alien::Build>, L<Alien::zlib>,
L<http://www.libpng.org/pub/png/libpng.html>

=head1 AUTHOR

goosh_cpan E<lt>goosh@cpan.orgE<gt>

=head1 LICENSE

This module is free software; you can redistribute it and/or modify it under
the same terms as Perl itself. libpng has its own license, the PNG Reference
Library License.

=cut
