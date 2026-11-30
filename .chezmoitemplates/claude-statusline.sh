#!/usr/bin/env bash
# Claude Code status line: model │ directory (git branch) │ context left │ output style
# Claude Code pipes session JSON on stdin; fields documented at
# https://code.claude.com/docs/en/statusline

input=$(cat)

# One jq call, one field per line. remaining_percentage is null early in a
# session (before the first API response), so it comes out empty then.
{
	IFS= read -r model
	IFS= read -r cwd
	IFS= read -r left
	IFS= read -r style
} < <(printf '%s' "$input" | jq -r '
	(.model.display_name // "?"),
	(.workspace.current_dir // .cwd // ""),
	(.context_window.remaining_percentage | if . == null then "" else (round | tostring) end),
	(.output_style.name // "")
')

dir="${cwd/#$HOME/\~}"
branch=$(git -C "$cwd" --no-optional-locks symbolic-ref --short HEAD 2>/dev/null ||
	git -C "$cwd" --no-optional-locks rev-parse --short HEAD 2>/dev/null)

sep=$'\033[2m │ \033[0m'

out=$(printf '\033[35m%s\033[0m' "$model")
out+="$sep"$(printf '\033[36m%s\033[0m' "$dir")
[ -n "$branch" ] && out+=$(printf ' \033[1;34m(%s)\033[0m' "$branch")

if [ -n "$left" ]; then
	if [ "$left" -ge 50 ]; then color=32   # green
	elif [ "$left" -ge 20 ]; then color=33 # yellow
	else color=31                          # red
	fi
	out+="$sep"$(printf '\033[%sm%s%% context left\033[0m' "$color" "$left")
fi

[ -n "$style" ] && out+="$sep"$(printf '\033[90m%s\033[0m' "$style")

printf '%s\n' "$out"
