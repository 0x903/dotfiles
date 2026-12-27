# /etc/skel/.bashrc
#
# This file is sourced by all *interactive* bash shells on startup,
# including some apparently interactive shells such as scp and rcp
# that can't tolerate any output.  So make sure this doesn't display
# anything or bad things will happen !


# Test for an interactive shell.  There is no need to set anything
# past this point for scp and rcp, and it's important to refrain from
# outputting anything in those cases.
if [[ $- != *i* ]] ; then
	# Shell is non-interactive.  Be done now!
	return
fi


# Put your fun stuff here.
PS1="\[\e[38;2;108;74;150m\]larpintosh@gentoo:\w\$ \[\e[0m\]"

eval "$(starship init bash)"
# alias fastfetch="fastfetch --logo-color-1 blue --logo-color-2 white"
alias spear="doas emerge --g"

fastfetch


export PATH="$HOME/.local/bin:$PATH"

source /home/larpintosh/.config/broot/launcher/bash/br

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# opencode
export PATH=/home/larpintosh/.opencode/bin:$PATH
export PATH="$HOME/.local/bin:$PATH"
export PATH="/usr/lib/wine-vanilla-11.0/bin:$PATH"
