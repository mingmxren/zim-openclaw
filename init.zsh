(( ${+commands[openclaw]} || ${+commands[asdf]} && ${+functions[_direnv_hook]} )) && () {

  local command=${commands[openclaw]:-"$(${commands[asdf]} which openclaw 2> /dev/null)"}
  [[ -z $command ]] && return 1

  local compfile=$1/functions/_openclaw
  if [[ ! -e $compfile || $compfile -ot $command ]]; then
    $command completion -s zsh >| $compfile
    print -u2 -PR "* Detected a new version 'openclaw'. Regenerated completions."
  fi
} ${0:h}
