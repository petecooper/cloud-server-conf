if [ -n "$BASH_VERSION" ]; then
    if [ -f "$HOME/.bashrc" ]; then
        . "$HOME/.bashrc"
    fi
fi

if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

if [ -f "$HOME/.cloud-server-scripts-installed" ] ; then
    rm -rf $HOME/__/
    rm -rf $HOME/cloud-server-scripts/
    mkdir -p $HOME/__/
    git clone --depth 1 https://github.com/petecooper/cloud-server-scripts.git $HOME/cloud-server-scripts/ &> /dev/null
    mv $HOME/cloud-server-scripts/__/*.sh $HOME/__/
    rm -rf $HOME/cloud-server-scripts/
    echo -e '`cloud-server-scripts` updated.'
fi

if [ -f "/usr/bin/free" ] ; then
    free -h
fi

if [ -f "/usr/bin/duf" ] ; then
    duf --only local --only-fs ext4,xfs --output mountpoint,size,used,avail,usage --width 115
fi

if [  -f "/etc/cloud/cloud-init.disabled" ] ; then
	echo -e '[\xE2\x9C\x94] `cloud-init` disabled.' ; else
	echo -e '\n***************************\n* [\xE2\x9C\x98] Check `cloud-init`! *\n***************************' ;
fi

if [  -f "/swapfile" ] ; then
    echo -e '[\xE2\x9C\x94] Swapfile ready.' ; else
    echo -e '\n*************************\n* [\xE2\x9C\x98] Swapfile missing! *\n*************************' ;
fi
