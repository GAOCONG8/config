function hl_git_init --description '初始化当前仓库的 Git 用户与 Gerrit commit-msg 钩子'
    set -l default_name gaocong
    set -l default_email cong.gao@hollyland.com

    argparse -n hl_git_init 'n/name=' 'e/email=' 'H/no-hooks' 'h/help' -- $argv
    or return 1

    if set -q _flag_help
        echo "用法: hl_git_init [-n 名字] [-e 邮箱] [--no-hooks]"
        echo "  -n, --name       设置 git user.name（默认 $default_name）"
        echo "  -e, --email      设置 git user.email（默认 $default_email）"
        echo "  -H, --no-hooks   不安装 Gerrit commit-msg 钩子"
        return 0
    end

    if not git rev-parse --is-inside-work-tree >/dev/null 2>&1
        echo "❌ Not inside a git repository" >&2
        return 1
    end

    set -l name $default_name
    set -q _flag_name; and set name $_flag_name
    set -l email $default_email
    set -q _flag_email; and set email $_flag_email

    git config --local user.name $name
    git config --local user.email $email
    echo "✅ Git user set to: $name <$email>"

    if set -q _flag_no_hooks
        echo "ℹ️  跳过 commit-msg hook 安装"
        return 0
    end

    set -l hook_src (status dirname)/../hooks/commit-msg
    set -l hook_dst (git rev-parse --git-path hooks/commit-msg)

    if test -e $hook_dst
        echo "ℹ️  commit-msg hook 已存在，跳过: $hook_dst"
        return 0
    end

    if not test -f $hook_src
        echo "❌ 找不到 hook 模板: $hook_src" >&2
        return 1
    end

    mkdir -p (dirname $hook_dst)
    cp $hook_src $hook_dst
    chmod +x $hook_dst
    echo "✅ Gerrit commit-msg hook 已安装: $hook_dst"
end
