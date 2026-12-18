#!/bin/sh
set -e

# Use the user-local R installation when the container still has an older R.
local_r="$HOME/.local/opt/R/4.6.2"
if [ -x "$local_r/bin/Rscript" ]; then
    export PATH="$local_r/bin:$PATH"
    export R_HOME="$local_r/lib/R" RHOME="$local_r/lib/R"
    export QUARTO_R="$local_r/bin"
fi

quarto render two_arm_parallel_ame_time.qmd
