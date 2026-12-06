# goenv ships completions for bash and zsh only. `goenv init - fish` does
# register a fish rule, but it calls `goenv completions` without a command name
# for the first word, so subcommands never complete, and it offers --help
# everywhere. fish loads this file on the first <Tab> after `goenv`, i.e. after
# goenv init has run, so drop that rule and use these instead.
complete -c goenv -e
complete -c goenv -f
# subcommands; `goenv commands` also prints the active Go version first
complete -c goenv -n __fish_use_subcommand -a '(goenv commands 2>/dev/null | string match -rv "^[0-9]")'
# arguments: installable or installed Go versions, depending on the subcommand
complete -c goenv -n 'not __fish_use_subcommand' \
    -a '(goenv completions (commandline -opc)[2] 2>/dev/null | string match -rv "^-")'
