# .zprofile
# use to set path and editor

if [[ -d /opt/homebrew ]] ; then
    eval "$(/opt/homebrew/bin/brew shellenv)"

    if [[ -d $HOMEBREW_PREFIX/opt/python/libexec/bin ]] ; then 
        export PATH="$HOMEBREW_PREFIX/opt/python/libexec/bin:$PATH"
    fi

    if [[ -d $HOMEBREW_PREFIX/opt/git/bin ]] ; then 
        export PATH="$HOMEBREW_PREFIX/opt/git/bin:$PATH"
    fi

    if [[ -d $HOMEBREW_PREFIX/opt/rustup/bin ]] ; then 
        export PATH="$HOMEBREW_PREFIX/opt/rustup/bin:$PATH"
    fi
fi

if [[ -d $HOME/.zsh/bin ]] ; then
    export PATH="$HOME/.zsh/bin:$PATH"
fi

if [[ -d $HOME/.local/bin ]] ; then
    export PATH="$HOME/.local/bin:$PATH"
fi

if [[ -d $HOME/.bun/bin ]] ; then
    export PATH="$HOME/.bun/bin:$PATH"
fi
