#!/usr/bin/env fish

if type -q sync.sh
    sync.sh
else
    echo 'warning: sync.sh is not on PATH' >&2
end

if test (hostname -s) != avokadas
    if test -x ~/projects/sync/pull.sh
        cd ~/projects/sync
        git pull
        ~/projects/sync/pull.sh
    else
        echo 'warning: ~/projects/sync/pull.sh is unavailable' >&2
    end
end
