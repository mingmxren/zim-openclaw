# 去掉了多余的 direnv 检查
(( ${+commands[openclaw]} || ${+commands[asdf]} )) && () {
  local command=${commands[openclaw]:-"$(${commands[asdf]} which openclaw 2> /dev/null)"}
  [[ -z $command ]] && return 1
  local compfile=$1/functions/_openclaw
  if [[ ! -e $compfile || $compfile -ot $command ]]; then
    # 这里加了 awk，专门用来剔除第一行的空行
    $command completion -s zsh | awk 'NR==1 && /^$/ {next} {print}' >| $compfile
    print -u2 -PR "* Detected a new version 'openclaw'. Regenerated completions."
  fi
} ${0:h}
