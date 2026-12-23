## Cfasbx 一键脚本（2026.12.19）

1. 基于 Sing-box + Xray + Cloudflared-Argo 三内核自动分配，三内核从官方源拉取，非第三方。
2. 支持 Linux 类主流 VPS 系统（建议最新版系统），SSH 脚本支持非 root 环境运行。
3. 客户端支持：各类单协议分享、clash/mihomo/singbox 聚合订阅分享。
4. Argo tunnels 支持 TCP/UDP（quic），`agqc="dual"` 为 TCP/UDP 双模式同时运行。
5. 所有代理协议都无需域名（除了 Argo 固定隧道、IP 端口 CDN），支持单个或多个代理协议任意组合并快速重置更换。

已支持：AnyTLS、Any-reality、Vless-xhttp-reality-vision-enc、Vless-tcp-reality-vision、Vless-xhttp-vision-enc、Vless-ws-vision-enc、Shadowsocks-2022、Vmess-ws、Socks5、Hysteria2、Tuic、Argo 临时/固定隧道（Vless-ws-vision-enc 或 Vmess-ws）。

**客户端推荐**

- 安卓：Nekobox-starifly 版（全协议支持）、V2rayNG 官方版、[Hiddify](https://github.com/hiddify/hiddify-app/releases)
- Windows：V2rayN 官方版（全协议支持）、[Hiddify](https://github.com/hiddify/hiddify-app/releases)
- iOS：Happ、OneXray、Streisand、[Hiddify](https://github.com/hiddify/hiddify-app/releases)

## 一、自定义变量参数说明

变量值填写在 `""` 之间；删除变量即在 `""` 之间留空。

| 变量意义 | 变量名称 | 填写值 | 删除变量（留空） | 说明 |
|---|---|---|---|---|
| 1、启用vless-tcp-reality-v | `vlpt` | 端口指定 | 关闭vless-tcp-reality-v：端口随机 | 必选之一 【xray内核：TCP】 |
| 2、启用vless-xhttp-reality-enc | `xhpt` | 端口指定 | 关闭vless-xhttp-reality-enc：端口随机 | 必选之一 【xray内核：TCP】 |
| 3、启用vless-xhttp-enc | `vxpt` | 端口指定 | 关闭vless-xhttp-enc：端口随机 | 必选之一 【xray内核：TCP】 |
| 4、启用vless-ws-enc | `vwpt` | 端口指定 | 关闭vless-ws-enc：端口随机 | 必选之一 【xray内核：TCP】 |
| 5、启用shadowsocks-2022 | `sspt` | 端口指定 | 关闭shadowsocks-2022：端口随机 | 必选之一 【singbox内核：TCP】 |
| 6、启用anytls | `anpt` | 端口指定 | 关闭anytls：端口随机 | 必选之一 【singbox内核：TCP】 |
| 7、启用any-reality | `arpt` | 端口指定 | 关闭any-reality：端口随机 | 必选之一 【singbox内核：TCP】 |
| 8、启用vmess-ws | `vmpt` | 端口指定 | 关闭vmess-ws：端口随机 | 必选之一 【xray/singbox内核：TCP】 |
| 9、启用socks5 | `sopt` | 端口指定 | 关闭socks5：端口随机 | 必选之一 【xray/singbox内核：TCP】 |
| 10、启用hysteria2 | `hypt` | 端口指定 | 关闭hy2：端口随机 | 必选之一 【singbox内核：UDP】 |
| 11、启用tuic | `tupt` | 端口指定 | 关闭tuic：端口随机 | 必选之一 【singbox内核：UDP】 |
| 12、warp开关 | `warp` | 详见下方15种warp出站模式图 | 关闭warp：singbox与xray内核协议都启用warp全局V4+V6 | 可选，详见下方15种warp出站模式图 |
| 13、argo开关 | `argo` | 填写vwpt或者vmpt | 关闭argo隧道：关闭argo隧道 | 可选，填写vmpt或vwpt时，vmess-ws或vless-ws变量vmpt或vwpt必须启用，且固定隧道必须填写vmpt或vwpt端口vxpt端口 |
| 14、argo固定隧道域名 | `agn` | 托管在CF上的域名 | 使用临时隧道：使用临时隧道 | 可选，argo填写vmpt或vwpt时才可激活固定隧道 |
| 15、argo固定隧道token | `agk` | CF获取的ey开头的token | 使用临时隧道：使用临时隧道 | 可选，argo填写vmpt或vwpt时才可激活固定隧道 |
| 16、uuid密码 | `uuid` | 符合uuid规定格式 | 随机生成：随机生成 | 可选 |
| 17、reality域名（仅支持reality类协议） | `reym` | 符合reality域名规定 | apple官网：apple官网 | 可选，使用CF类域名时：服务器ip:节点端口的组合，可作为ProxyIP/客户端地址反代IP（建议高位端口或纯IPV6下使用，以防被扫泄露） |
| 18、vmess-ws、vless-xhttp/ws-enc在客户端的host地址 | `cdnym` | CF解析IP的域名 | vmess-ws、vless-xhttp/ws-enc为直连：vmess-ws、vless-xhttp/ws-enc为直连 | 可选，使用80系CDN或者回源CDN时可设置，否则客户端host地址需手动更改为CF解析IP的域名 |
| 19、切换ipv4或ipv6配置 | `ippz` | 填写4或者6 | 自动识别IP配置：自动识别IP配置 | 可选，4表示IPV4配置输出，6表示IPV6配置输出 |
| 20、添加所有节点名称前缀 | `name` | 任意字符 | 默认协议名前缀：默认协议名前缀 | 可选 |
| 21、开启IP订阅链接 | `sub` | 填写y | 关闭IP订阅链接：关闭IP订阅链接 | 可选 |
| 22、IP订阅链接密码 | `subid` | 任意字符 | uuid：uuid | 可选 |
| 23、IP订阅链接端口 | `subpt` | 端口指定 | 随机端口：随机端口 | 可选 |
| 24、argo优选IP域名 | `cfip` | 填写IPV4或者[IPV6]或者域名 | 默认优选域名：默认优选域名 | 可选，IP域名之间留空格，仅限填写两个 |
| 25、hysteria2端口跳跃 | `hyjpt` | 范围端口或者单端口或者一起混用 | 关闭端口跳跃：关闭端口跳跃 | 可选，范围端口格式为小数字:大数字，每组端口之间留空格 |
| 26、【仅容器类docker】监听端口，网页查询 | `PORT` | 端口指定 | 3000：3000 | 可选 |
| 27、【仅容器类docker】启用vless-ws-tls | `DOMAIN` | 服务器域名 | 关闭vless-ws-tls：关闭vless-ws-tls | 可选，vless-ws-tls可独立存在，uuid变量必须启用 |

## 二、SSH 一键变量脚本模版说明

脚本以 `变量名称="变量值"` 的单个或多个组合 + 主脚本的形式运行。

默认主脚本（curl）：

```bash
bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

如报错 curl not found，可换用 wget：

```bash
bash <(wget -qO- https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

必选其一的协议端口变量：`vwpt=""`、`vmpt=""`、`vmpt="" argo="vmpt"`、`vwpt="" argo="vwpt"`、`vlpt=""`、`xhpt=""`、`anpt=""`、`arpt=""`、`hypt=""`、`tupt=""`、`sspt=""`、`vxpt=""`、`sopt=""`agqc="dual" 。

请参考「一、自定义变量参数说明」中变量的作用说明，变量值填写在 `""` 之间，变量之间空一格，不用的变量可以删除。

### 模版 1：多个任意协议组合运行

```bash
sspt="" vlpt="" vmpt="" vwpt="" hypt="" tupt="" xhpt="" vxpt="" anpt="" arpt="" sopt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

### 模版 2：主流 TCP 或 UDP 单个协议运行

Vless-Tcp-Reality-vision 协议节点：

```bash
vlpt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vless-Xhttp-Reality-vision-enc 协议节点（默认开启 ENC 加密）：

```bash
xhpt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vless-Xhttp-vision-enc 协议节点（默认开启 ENC 加密，IDX-Google-VPS 容器支持）：

```bash
vxpt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```
    #tcp udp双协议
vxpt="" agqc="dual" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```
Vless-ws-vision-enc 协议节点（默认开启 ENC 加密）：

```bash
vwpt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Shadowsocks-2022 协议节点：

```bash
sspt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

AnyTLS 协议节点：

```bash
anpt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Any-Reality 协议节点：

```bash
arpt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vmess-ws 协议节点：

```bash
vmpt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Socks5 协议节点（配合其他应用内置代理使用，勿做节点直接使用）：

```bash
sopt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Hysteria2 协议节点：

```bash
hypt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Tuic 协议节点：

```bash
tupt="" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

### 模版 3：开启 CDN 优选的节点运行

Argo 临时/固定隧道运行优选节点，类似无公网的 IDX-Google-VPS 容器推荐使用此脚本，快速一键内网穿透获取节点。

Vmess-ws-argo 临时隧道 CDN 优选节点：

```bash
vmpt="" argo="vmpt" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vless-ws-vision-enc-argo 临时隧道 CDN 优选节点：

```bash
vwpt="" argo="vwpt" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vmess-ws-argo 固定隧道 CDN 优选节点，必须填写端口（vmpt）、域名（agn）、token（agk）：

```bash
vmpt="CF设置的URL端口" argo="vmpt" agn="解析的CF域名" agk="CF获取的token" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vless-ws-vision-enc-argo 固定隧道 CDN 优选节点，必须填写端口（vwpt）、域名（agn）、token（agk）：

```bash
vwpt="CF设置的URL端口" argo="vwpt" agn="解析的CF域名" agk="CF获取的token" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vmess-ws 的 80 系端口、回源端口的 CDN 优选节点：

```bash
vmpt="80系端口、指定回源端口" cdnym="CF解析IP的域名" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vless-Xhttp-vision-enc 的 80 系端口、回源端口的 CDN 优选节点：

```bash
vxpt="80系端口、指定回源端口" cdnym="CF解析IP的域名" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

Vless-ws-vision-enc 的 80 系端口、回源端口的 CDN 优选节点：

```bash
vwpt="80系端口、指定回源端口" cdnym="CF解析IP的域名" bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)
```

## 三、多功能 SSH 快捷方式命令组

说明：首次安装成功后需重连 SSH，`cfasbx 命令` 的快捷方式才可生效；如未生效，请使用 `主脚本 命令` 的快捷方式。

1. 查看 Argo 固定域名、固定隧道 token、临时域名、当前已安装节点信息：`cfasbx list` 或者 `主脚本 list`
2. 更换、增加、删除变量组：`自定义各种协议变量组 cfasbx rep` 或者 `自定义各种协议变量组 主脚本 rep`
3. 更新脚本：`原已安装的自定义各种协议变量组 主脚本 rep`
4. 更新 Xray 或 Singbox 内核：`cfasbx upx` 或 `cfasbx ups`，或者 `主脚本 upx` / `主脚本 ups`
5. 更新 Argo（cloudflared）：`cfasbx upa [可选版本号]` 或者 `主脚本 upa [可选版本号]`（只替换程序，不改密钥/域名/token）
6. 重启脚本：`cfasbx res` 或者 `主脚本 res`
7. 卸载脚本：`cfasbx del` 或者 `主脚本 del`
8. 临时切换 IPv4/IPv6 节点配置（双栈 VPS 专享）：显示 IPv4 节点配置 `ippz=4 cfasbx list`，显示 IPv6 节点配置 `ippz=6 cfasbx list`

声明：所有代码来源于 Github 社区与 Gemini、Claude 与 Muse 的整合。
