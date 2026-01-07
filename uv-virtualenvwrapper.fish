# Fish shell functions to act as a virtualenvwrapper replacement for uv
#
# Author: Jan Lebert
# License: MIT
# Project home page: https://github.com/sitic/uv-virtualenvwrapper
#
# Usage:
#   source uv-virtualenvwrapper.fish
#
#   mkvirtualenv [uv_venv_args...] <name>
#   workon <name>
#   rmvirtualenv <name>
#   lsvirtualenv
#

set -gx WORKON_HOME (test -n "$WORKON_HOME" && echo $WORKON_HOME || echo $HOME/.virtualenvs)

function _mkdir_workon_home
    mkdir -p $WORKON_HOME
end

function lsvirtualenv
    find $WORKON_HOME -mindepth 1 -maxdepth 1 -type d -exec basename {} \; 2>/dev/null
end

function workon
    if test (count $argv) -eq 0
        lsvirtualenv
        return 0
    end

    set -l venv_name $argv[1]
    set -l venv_path $WORKON_HOME/$venv_name

    if not test -d $venv_path
        echo "Virtualenv '$venv_name' not found in $WORKON_HOME" >&2
        return 1
    end

    source $venv_path/bin/activate.fish
end

function mkvirtualenv
    if test (count $argv) -eq 0
        echo "Usage: mkvirtualenv [uv_venv_args...] <name>" >&2
        return 1
    end

    _mkdir_workon_home

    set -l venv_name $argv[-1]
    set -l uv_args $argv[1..-2]
    set -l venv_path $WORKON_HOME/$venv_name

    if test -d $venv_path
        echo "Virtualenv '$venv_name' already exists" >&2
        return 1
    end

    uv venv $uv_args --seed $venv_path
    and workon $venv_name
end

function rmvirtualenv
    if test (count $argv) -eq 0
        echo "Usage: rmvirtualenv <name>" >&2
        return 1
    end

    set -l venv_name $argv[1]
    set -l venv_path $WORKON_HOME/$venv_name

    if not test -d $venv_path
        echo "Virtualenv '$venv_name' not found" >&2
        return 1
    end

    rm -rf $venv_path
    and echo "Removed virtualenv '$venv_name'"
end

# Setup tab completion
complete -c workon -d "Activate virtualenv" -a "(lsvirtualenv)"
complete -c rmvirtualenv -d "Remove virtualenv" -a "(lsvirtualenv)"
