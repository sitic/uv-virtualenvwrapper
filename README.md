# uv-virtualenvwrapper

A lightweight replacement for [virtualenvwrapper](https://virtualenvwrapper.readthedocs.io) when using [uv](https://github.com/astral-sh/uv).


## Why uv-virtualenvwrapper?

[uv](https://github.com/astral-sh/uv) is a fantastic, high-performance tool for managing Python packages and virtual environments. However, it currently lacks a built-in way to easily manage multiple named environments in a centralized location (see [feature request](https://github.com/astral-sh/uv/issues/1495)).


`uv-virtualenvwrapper` fills this gap by providing a simple bash/zsh script with tab completion, mirroring the core functionality of virtualenvwrapper specifically for use with uv. It allows for quick creation, activation, removal, and listing of named Python virtual environments. Virtual environments are stored centrally in `~/.virtualenvs` by default and can be activated with `workon <name>`. Pre/postactivate hooks from virtualenvwrapper are not supported.

## Installation

### Method 1: Direct Download

1. **Download the script:**
   - For bash/zsh: Download [uv-virtualenvwrapper.sh](https://github.com/sitic/uv-virtualenvwrapper/blob/main/uv-virtualenvwrapper.sh).
   - For fish: Download [uv-virtualenvwrapper.fish](https://github.com/sitic/uv-virtualenvwrapper/blob/main/uv-virtualenvwrapper.fish).
2. **Add to shell config:**
   - **Bash**: Add `source /path/to/uv-virtualenvwrapper.sh` to `~/.bashrc`
   - **Zsh**: Add `source /path/to/uv-virtualenvwrapper.sh` to `~/.zshrc`
   - **Fish**: Add `source /path/to/uv-virtualenvwrapper.fish` to `~/.config/fish/config.fish`

### Method 2: Install with `uv`
1. **Install [uv-virtualenvwrapper](https://pypi.org/project/uv-virtualenvwrapper/)**:
    ```bash
    uv tool install uv-virtualenvwrapper
    ```
2. **Add to shell config:**
   - **Bash**: Add `source $(which uv-virtualenvwrapper.sh)` to `~/.bashrc`
   - **Zsh**: Add `source $(which uv-virtualenvwrapper.sh)` to `~/.zshrc`
   - **Fish**: Add `source (which uv-virtualenvwrapper.fish)` to `~/.config/fish/config.fish`

## Usage

| Command                       | Description                                                                                |
| :---------------------------- | :----------------------------------------------------------------------------------------- |
| `mkvirtualenv [options] <name>` | Creates a new virtual environment named `<name>` and activates it. All options are passed to `uv venv --seed`. |
| `workon [name]`               | Activates the virtual environment named `<name>`. If no name is given, lists available environments. |
| `rmvirtualenv <name>`          | Removes the virtual environment named `<name>`.                                             |
| `lsvirtualenv`                 | Lists all available virtual environments.                                                 |
| `deactivate`                  | Deactivates the current virtual environment. (Standard `venv` command)                      |

Virtual environments are stored in `WORKON_HOME` (default: `~/.virtualenvs`).

Example:
```bash
$ mkvirtualenv myenv
$ uv pip install requests
$ deactivate

[...]

$ workon myenv
$ uv pip list
```

## License
[MIT License](LICENSE.md)

## Links
* [GitHub repository](https://github.com/sitic/uv-virtualenvwrapper)
* [PyPI package](https://pypi.org/project/uv-virtualenvwrapper/)