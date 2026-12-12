use strict;
use warnings;

use POSIX qw(LC_NUMERIC setlocale);

setlocale(LC_NUMERIC, 'C');

sub parse_numeric_tokens {
    my ($text) = @_;
    my @numbers;

    for my $token (split /\s+/, $text) {
        next unless $token =~ /\A[+-]?(?:\d+(?:\.\d*)?|\.\d+)\z/;
        push @numbers, 0 + $token;
    }

    return @numbers;
}

sub average_numbers {
    my @numbers = @_;
    return undef unless @numbers;

    my $sum = 0;
    $sum += $_ for @numbers;
    return $sum / @numbers;
}

sub main {
    my @args = @_;
    if (@args != 1) {
        print STDERR "Usage: perl avgnums-pl.pl <file>\n";
        return 2;
    }

    my $path = $args[0];
    open my $file, '<', $path or do {
        print STDERR "avgnums-pl: cannot read '$path': $!\n";
        return 1;
    };
    local $/;
    my $contents = <$file> // '';
    close $file;

    my @numbers = parse_numeric_tokens($contents);
    my $average = average_numbers(@numbers);
    if (!defined $average) {
        print "avgnums-pl: none\n";
        return 0;
    }

    print sprintf("%g\n", $average);
    return 0;
}

exit main(@ARGV) unless caller;

1;
