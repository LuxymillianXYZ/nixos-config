alias ff='fastfetch'
alias syu='sudo nix flake update; sudo nixos-rebuild switch; reboot'
alias nixconf='sudo nano /etc/nixos/configuration.nix'
alias bashrel='clear && source ~/.bashrc'
alias nixdot='cd /etc/nixos/dotfiles'

PS1='\[\e[38;5;92m\]\u\[\e[0m\]@\[\e[38;5;40m\]\h\[\e[0m\] \[\e[38;5;220m\]\w\[\e[0m\] -> '

ff
