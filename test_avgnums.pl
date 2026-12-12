use strict;
use warnings;

use FindBin qw($Bin);
use Test::More tests => 9;

require "$Bin/avgnums-pl.pl";

is_deeply(
    [main::parse_numeric_tokens("10 20\n30")],
    [10, 20, 30],
    'parses integer tokens',
);

is_deeply(
    [main::parse_numeric_tokens('1.5 2.25 .25 4.')],
    [1.5, 2.25, 0.25, 4],
    'parses decimal tokens',
);

is_deeply(
    [main::parse_numeric_tokens('-4 +2 -0.5')],
    [-4, 2, -0.5],
    'parses signed tokens',
);

is(main::average_numbers(8), 8, 'averages a single value');
is(main::average_numbers(10, 20, 30), 20, 'averages integers');
is(main::average_numbers(1.5, 2.5), 2, 'averages decimals');
ok(!defined main::average_numbers(), 'returns no average for no numeric values');
is_deeply([main::parse_numeric_tokens('')], [], 'empty input has no numeric tokens');

is_deeply(
    [main::parse_numeric_tokens('10 nope 20 1e3 30x')],
    [10, 20],
    'skips malformed tokens and unsupported scientific notation',
);
