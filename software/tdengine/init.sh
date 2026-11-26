#!/bin/bash

# taos 会回显批处理 SQL，并且部分 SQL 错误不会反映在进程退出码中。
set +x
container_id=${1:?需要传入 TDengine 容器 ID}

query() {
    local password=$1 sql=$2 output
    output=$(printf '%s\n' "$password" "$sql" | docker exec -i "$container_id" bash -c '
        IFS= read -r password || exit 1
        args=(-u root -f /dev/stdin)
        if [[ -n "$password" ]]; then
            args+=("-p$password")
        fi
        exec timeout -k 2s 8s taos "${args[@]}"
    ' 2>&1) || return 1
    grep -q '^Query OK,' <<< "$output"
}

fail() {
    printf 'TDengine：%s\n' "$1" >&2
    exit 1
}

password_file="$(dirname "${BASH_SOURCE[0]}")/.root-password"
if [[ -e "$password_file" ]]; then
    root_password=$(< "$password_file") || fail "无法读取本地密码文件"
    [[ -n "$root_password" && "$root_password" != *$'\n'* ]] || fail "本地密码文件必须包含一行非空密码"
else
    printf '请输入 TDengine 新 root 密码（继续初始化时输入上次设置的密码）：' >&2
    IFS= read -rs root_password || exit 1
    printf '\n请再次输入：' >&2
    IFS= read -rs confirmation || exit 1
    printf '\n' >&2
    [[ -n "$root_password" && "$root_password" == "$confirmation" ]] || fail "密码不能为空，两次输入必须一致"
fi
# 此版本 taos CLI 会把 SQL 中的 >> 当成输出重定向。
[[ "$root_password" != *'>>'* ]] || fail "当前版本的 taos CLI 不支持密码包含 >>"

printf '等待 TDengine 可用并设置 root 密码…\n' >&2
deadline=$((SECONDS + 60))
while true; do
    if query '' 'SHOW DATABASES;'; then
        if query "$root_password" 'SHOW DATABASES;'; then
            fail "新密码必须与镜像初始密码不同"
        fi
        sql_password=${root_password//\\/\\\\}
        sql_password=${sql_password//\'/\\\'}
        query '' "ALTER USER root PASS '$sql_password';" || fail "修改 root 密码失败"
        break
    fi
    if query "$root_password" 'SHOW DATABASES;'; then
        break
    fi
    (( SECONDS < deadline )) || fail "未能连接数据库，请检查容器状态和输入的密码"
    sleep 2
done

query "$root_password" 'SHOW DATABASES;' || fail "使用新密码重新连接失败"
