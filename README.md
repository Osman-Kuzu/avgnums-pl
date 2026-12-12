# avgnums-pl
avgnums-pl prints the average of numeric tokens found in a local text file.
## What it does
The program splits file content on whitespace and accepts signed integers and decimal values such as `-4`, `+2`, `1.5`, `.25`, and `4.`. Malformed tokens, including scientific notation, are skipped. If the file has no numeric tokens, it prints `avgnums-pl: none` and exits 0. Otherwise it prints the average as one line using Perl's `%g` formatting. A wrong argument count prints usage to stderr and exits 2; an unreadable file prints an error to stderr and exits 1.
## Quick start
```
perl avgnums-pl.pl sample.txt
```
```
20
```
The output means the numbers read from the local `sample.txt` file, 10, 20, and 30, have an average of 20.
## Tests
```
perl test_avgnums.pl
```
Core Perl modules only.
## Roadmap
Further work is tracked in [ROADMAP.md](ROADMAP.md), including adding weighted-average support.
