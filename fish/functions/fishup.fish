function fishup --description '重新加载 fish 配置（~/.config/fish 已软链接到本仓库）'
    set -l dir $HOME/.config/fish
    if not test -d $dir
        echo "[fishup] 配置目录不存在: $dir" >&2
        return 1
    end

    for f in $dir/functions/*.fish
        source $f
    end
    for f in $dir/conf.d/*.fish
        source $f
    end
    source $dir/config.fish

    echo "[fishup] 已重新加载 $dir" >&2
end
