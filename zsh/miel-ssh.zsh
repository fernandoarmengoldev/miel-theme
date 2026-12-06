# Miel over SSH: colours are drawn by the terminal on the machine you connect from.
# Add this to the server's ~/.zshrc: on SSH login it sends the Miel palette to your
# terminal (OSC 4/10/11/12) and asks it to restore its own palette on exit.
if [[ -n $SSH_CONNECTION && -o interactive && -t 1 && $TERM != linux && -z $TMUX ]]; then
    _miel=(2b251a c96261 cb9a67 e4a828 a3876f d78c2c c9b473 cfc6b0
            5c5240 cf8484 d1ae89 e1b454 b19c8a d69e55 d1c294 f3ecdc)
    for i in {1..16}; do printf '\e]4;%d;#%s\a' $((i-1)) $_miel[i]; done
    printf '\e]10;#e6dbc0\a\e]11;#1c1810\a\e]12;#e1b454\a'
    unset _miel i
    zshexit() { printf '\e]104\a\e]110\a\e]111\a\e]112\a'; }
fi
