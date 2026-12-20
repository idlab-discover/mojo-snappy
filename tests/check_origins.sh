#!/usr/bin/env bash
set -euo pipefail

# A failure to import the module or link a program must not count as a pass.
for include in src build; do
    if output=$(mojo build -I "$include" tests/compile_fail/stale_destination.mojo \
        -o build/stale-destination 2>&1); then
        echo "Expected the compiler to reject the stale destination view ($include)" >&2
        exit 1
    fi
    if ! grep -Fq "error: use of invalidated interior reference 'dst" <<< "$output"; then
        echo "$output" >&2
        exit 1
    fi
    echo "Rejected stale destination view ($include)"
done
