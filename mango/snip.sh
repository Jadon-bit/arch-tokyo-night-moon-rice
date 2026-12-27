#!/bin/sh
grim -l 0 -g "$(slurp)" - | tee ~/Pictures/"$(date +'%Y-%m-%d_%H-%M-%S').png" | wl-copy
