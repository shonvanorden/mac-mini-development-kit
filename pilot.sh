#!/bin/sh
# Mac mini pilot. Run with /bin/sh from the reviewed kit directory.
set -eu
umask 077
PATH=/usr/bin:/bin:/usr/sbin:/sbin
export PATH
unset CDPATH

stop() { printf 'STOP: %s\n' "$1" >&2; exit 1; }
exists() { [ -e "$1" ] || [ -L "$1" ]; }

case "$#" in 1) ;; *) stop 'Choose one action: doctor, create or check.' ;; esac
case "$1" in doctor|create|check) ;; *) stop 'Unknown action.' ;; esac
[ "$(uname -s)" = Darwin ] || stop 'Use macOS on the intended mini.'
uid=$(id -u) || stop 'Could not verify the account.'
[ "$uid" -gt 0 ] || stop 'Use your development account without sudo.'
case "${HOME:-}" in /|''|[!/]*) stop 'Expected an absolute home directory.' ;; esac
physical=$(cd -P "$HOME" && pwd -P) || stop 'Cannot open the home directory.'
[ "$physical" = "$HOME" ] && [ -O "$HOME" ] || stop 'Use a physical home owned by the current account.'

dev="$HOME/Developer"
projects="$dev/projects"
sample="$projects/hello-mini"
parent="$HOME"
while :; do
    if exists "$parent/.git"; then stop 'A parent is already a Git workspace.'; fi
    [ "$parent" != / ] || break
    parent=$(dirname "$parent")
done
nearest="$HOME"
for dir in "$dev" "$projects"; do
    if exists "$dir"; then
        [ ! -L "$dir" ] && [ -d "$dir" ] && [ -O "$dir" ] && [ -x "$dir" ] ||
            stop 'A parent is a link, inaccessible, unowned or not a directory.'
        if exists "$dir/.git"; then stop 'A parent is already a Git workspace.'; fi
        nearest="$dir"
    fi
done

check_sample() {
    for dir in "$sample" "$sample/.git" "$sample/.git/objects" "$sample/.git/refs"; do
        [ ! -L "$dir" ] && [ -d "$dir" ] && [ -O "$dir" ] || stop 'Missing or unexpected sample structure.'
    done
    for file in "$sample/.git/HEAD" "$sample/README.md"; do
        [ ! -L "$file" ] && [ -f "$file" ] && [ -O "$file" ] && [ -s "$file" ] ||
            stop 'Missing or unexpected sample file.'
    done
    printf 'Hello from the mini\n' | cmp -s - "$sample/README.md" ||
        stop 'The sample text differs. Preserve the existing files.'
    printf '%s\n' 'PASS: Sample text and basic Git directory layout match.'
}

if [ "$1" = check ]; then check_sample; exit 0; fi
tools=$(env -i PATH="$PATH" /usr/bin/xcode-select -p 2>/dev/null) && [ -x "$tools/usr/bin/git" ] ||
    stop 'Apple developer tools are missing or unselected. Ask the owner to review.'
if exists "$sample"; then stop 'hello-mini already exists. Never replace it.'; fi
[ -w "$nearest" ] && [ -x "$nearest" ] || stop 'Cannot write in the closest parent directory.'
if [ "$1" = doctor ]; then
    printf '%s\n' 'READY: macOS, developer tools selected, sample path free. Confirm the target mini yourself.'
    exit 0
fi

# Only create absent directories. A collision or partial failure is left for review.
for dir in "$dev" "$projects"; do
    if ! exists "$dir"; then mkdir "$dir" || stop 'Could not create a parent.'; fi
    [ -d "$dir" ] && [ ! -L "$dir" ] && [ -O "$dir" ] || stop 'A parent changed.'
done
mkdir "$sample" || stop 'Could not reserve the sample folder.'
cd -P "$sample" || stop 'Cannot enter the new folder.'
[ "$(pwd -P)" = "$sample" ] || stop 'Unexpected sample location.'
# Ignore inherited Git settings, template hooks, remotes and repository overrides.
env -i HOME="$HOME" TMPDIR="$sample" PATH="$PATH" GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null \
    GIT_TERMINAL_PROMPT=0 "$tools/usr/bin/git" init --quiet --template= ||
    stop 'Git initialization failed. Keep the partial sample for inspection.'
(set -C; printf 'Hello from the mini\n' > README.md) ||
    stop 'Could not create the sample file.'
check_sample
