function agyp --description 'Google Antigravity CLI 进程级代理启动器'
    set -l proxy_url http://127.0.0.1:7891
    set -l no_proxy_list localhost,127.0.0.1,::1

    set -lx HTTP_PROXY $proxy_url
    set -lx HTTPS_PROXY $proxy_url
    set -lx http_proxy $proxy_url
    set -lx https_proxy $proxy_url
    set -lx NO_PROXY $no_proxy_list
    set -lx no_proxy $no_proxy_list

    set -l target_bin
    for path in $HOME/.local/bin/agy /usr/local/bin/agy /usr/bin/agy
        if test -f $path; and test -x $path
            set target_bin $path
            break
        end
    end
    if test -z "$target_bin"
        set target_bin (command -v agy)
    end
    if test -z "$target_bin"
        echo '[错误] 未找到 Antigravity 命令行工具 (agy)！' >&2
        echo "请检查是否存在路径: $HOME/.local/bin/agy" >&2
        return 1
    end

    echo "[Antigravity CLI] 代理已设置为: $proxy_url"
    echo "[Antigravity CLI] 正在启动命令行端: $target_bin"
    exec $target_bin $argv
end
