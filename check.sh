#!/bin/sh
set -eu
test -s presets.txt
grep -q . presets.txt
# w7a5-723d
