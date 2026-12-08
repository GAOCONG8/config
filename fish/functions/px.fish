function px --description '进程级代理启动器：默认启动 agy，可将首个参数指定为要运行的程序'
    set -l proxy_url http://127.0.0.1:7891
    set -q PX_PROXY; and test -n "$PX_PROXY"; and set proxy_url $PX_PROXY

    set -l no_proxy_list localhost,127.0.0.1,::1
    set -q NO_PROXY; and test -n "$NO_PROXY"; and set no_proxy_list $NO_PROXY,$no_proxy_list

    set -lx HTTP_PROXY $proxy_url
    set -lx HTTPS_PROXY $proxy_url
    set -lx http_proxy $proxy_url
    set -lx https_proxy $proxy_url
    set -lx NO_PROXY $no_proxy_list
    set -lx no_proxy $no_proxy_list

    set -l target agy
    if test (count $argv) -gt 0; and not string match -q -- '-*' $argv[1]
        set target $argv[1]
        set -e argv[1]
    end

    set -l target_bin (command -v -- $target)
    if test -z "$target_bin"
        set target_bin $HOME/.local/bin/$target
        test -x $target_bin; or set -e target_bin
    end
    if test -z "$target_bin"
        echo "[px] 未找到可执行文件: $target" >&2
        echo "用法: px [程序名] [参数...]  默认为 agy" >&2
        return 1
    end

    echo "[px] 代理 $proxy_url -> $target_bin" >&2
    exec $target_bin $argv
end
