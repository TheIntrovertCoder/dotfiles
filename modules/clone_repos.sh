#!/bin/zsh

set -euo pipefail

REPOS=(
	"https://github.com/TheIntrovertCoder/Personal_Redirect.git"
)

clone_repos() {
	local dest_dir="$PWD/extensions"

	mkdir -p "$dest_dir"
	for repo in "${REPOS[@]}"; do
		repo_name="${repo##*/}"
		repo_name="${repo_name%.git}"
		target_dir="$dest_dir/$repo_name"

		if [[ -d "$target_dir/.git" ]]; then
			echo "ℹ️ Already cloned: $repo_name"
			continue
		elif [[ -e "$target_dir" ]]; then
			echo "❎ Error: $target_dir exists but is not a Git repository." >&2
			return 1
		fi

		echo "Cloning $repo_name..."
		git clone "$repo" "$target_dir" --depth 1

		if [[ -d "$target_dir/.git" ]]; then
			echo "✅ cloned $repo_name successfully"
			continue
		fi

	done
}
