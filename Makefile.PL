use strict;
use warnings;
use ExtUtils::MakeMaker 6.64;
use Alien::Build::MM;

my $abmm = Alien::Build::MM->new;

WriteMakefile($abmm->mm_args(
    NAME             => 'Alien::libpng',
    DISTNAME         => 'Alien-libpng',
    AUTHOR           => 'goosh_cpan <goosh@cpan.org>',
    VERSION_FROM     => 'lib/Alien/libpng.pm',
    ABSTRACT_FROM    => 'lib/Alien/libpng.pm',
    LICENSE          => 'perl_5',
    MIN_PERL_VERSION => '5.008004',
    CONFIGURE_REQUIRES => {
        'ExtUtils::MakeMaker' => '6.64',
        'Alien::Build::MM'    => '2.57',
    },
    BUILD_REQUIRES => { 'Alien::Build' => '2.57' },
    PREREQ_PM      => { 'Alien::Base'  => '2.57' },
    TEST_REQUIRES  => {
        'Test::More'  => '0.96',
        'Test::Alien' => 0,
    },
    META_MERGE => {
        'meta-spec' => { version => 2 },
        resources   => {
            repository => {
                type => 'git',
                url  => 'https://github.com/goosh-gh/Alien-libpng.git',
                web  => 'https://github.com/goosh-gh/Alien-libpng',
            },
            bugtracker => { web => 'https://github.com/goosh-gh/Alien-libpng/issues' },
        },
    },
));

sub MY::postamble { $abmm->mm_postamble }
