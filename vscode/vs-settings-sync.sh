#!/usr/bin/env bash
# Export or import user settings, keybindings, snippets and extensions for VS Code or VSCodium

if [[ ${BASH_SOURCE[0]} != "$0" ]]; then
    echo "Run with: bash ${BASH_SOURCE[0]:-script.sh} <import|export>" >&2
    return 1
fi

set -euo pipefail

usage() { echo "Usage: $0 <import|export|i|e> [--codium]" >&2; exit 1; }

mode=
app=Code
cli=code
for arg in "$@"; do
    case $arg in
        i|import) mode=import ;;
        e|export) mode=export ;;
        --codium) app=VSCodium cli=codium ;;
        *) usage ;;
    esac
done
[[ -n $mode ]] || usage

# Git-bash has APPDATA, Linux uses the XDG config folder
if [[ -n ${APPDATA:-} ]]; then
    config=$(cygpath -u "$APPDATA")
else
    config=${XDG_CONFIG_HOME:-$HOME/.config}
fi
user_dir="$config/$app/User"
backup="$(dirname "$(realpath "$0")")/vs-settings"

# Export copies user_dir > backup, import copies backup > user_dir
if [[ $mode == export ]]; then
    src=$user_dir dst=$backup
else
    src=$backup dst=$user_dir
fi
mkdir -p "$dst"
for item in settings.json keybindings.json snippets; do
    if [[ -e $src/$item ]]; then
        cp -r "$src/$item" "$dst/"
    fi
done

# Extensions, strip CR from Windows output, skip ones the marketplace does not have
if [[ $mode == export ]]; then
    "$cli" --list-extensions | tr -d '\r' > "$backup/extensions.txt"
elif [[ -f $backup/extensions.txt ]]; then
    tr -d '\r' < "$backup/extensions.txt" | while read -r ext; do
        "$cli" --install-extension "$ext" < /dev/null || echo "Skipped $ext" >&2
    done
fi
echo "$mode complete: $src > $dst"
