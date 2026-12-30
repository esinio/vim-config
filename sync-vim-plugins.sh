#!/usr/bin/env bash
set -u

PLUGIN_DIR="${HOME}/.vim/pack/plugins/start"
PLUGINS=(
  "vim-airline"
  "vim-fugitive"
  "vim-go"
  "nerdtree"
  "catppuccin"
)

update_vim() {
  local failed=0

  for plugin in "${PLUGINS[@]}"; do
    local repo="${PLUGIN_DIR}/${plugin}"
    echo "==> Updating ${plugin}"

    if [ ! -d "${repo}/.git" ]; then
      echo "SKIP: ${repo} 不是 git 仓库" >&2
      failed=1
      continue
    fi

    if ! git -C "${repo}" pull --rebase --autostash; then
      echo "FAIL: ${plugin} 更新失败" >&2
      failed=1
    fi
  done

  return "${failed}"
}

update_vim
