#!/bin/bash
export LANG=en_US.UTF-8
[ -z "${vlpt+x}" ] || vlp=yes
[ -z "${vmpt+x}" ] || { vmp=yes; vmag=yes; }
[ -z "${vwpt+x}" ] || { vwp=yes; vmag=yes; }
[ -z "${hypt+x}" ] || hyp=yes
[ -z "${tupt+x}" ] || tup=yes
[ -z "${xhpt+x}" ] || xhp=yes
[ -z "${vxpt+x}" ] || { vxp=yes; vmag=yes; }
[ -z "${anpt+x}" ] || anp=yes
[ -z "${sspt+x}" ] || ssp=yes
[ -z "${arpt+x}" ] || arp=yes
[ -z "${sopt+x}" ] || sop=yes
[ -z "${warp+x}" ] || wap=yes
[ -z "${alns+x}" ] || alns=yes
# 双隧道：argo="vmpt+vxpt" 入门版VMess-WS(agn2) + 性能版VLESS-XHTTP(agn)，一个固定隧道token，面板ingress双域名各指一个本地端口
if [ -n "${argo:-}" ] && [ "${argo#*+}" != "$argo" ]; then
if [ "$argo" != "vmpt+vxpt" ] && [ "$argo" != "vxpt+vmpt" ]; then echo "提示：双隧道只支持 argo=\"vmpt+vxpt\"，未做任何改动，再见！"; exit 1; fi
argo="vmpt+vxpt"
if [ -z "${vmpt:-}" ] || [ -z "${vxpt:-}" ] || [ -z "${agn:-}" ] || [ -z "${agn2:-}" ] || [ -z "${agk:-}" ]; then echo "提示：双隧道必须同时传 vmpt、vxpt、agn(XHTTP域名)、agn2(VMess域名)、agk，未做任何改动，再见！"; exit 1; fi
if [ "$vmpt" = "$vxpt" ]; then echo "提示：双隧道 vmpt 与 vxpt 不能同端口，未做任何改动，再见！"; exit 1; fi
if [ "$agn" = "$agn2" ]; then echo "提示：双隧道 agn 与 agn2 不能同域名，未做任何改动，再见！"; exit 1; fi
fi
if find /proc/*/exe -type l 2>/dev/null | grep -E '/proc/[0-9]+/exe' | xargs -r readlink 2>/dev/null | grep -Eq 'cfasbx/(s|x)' || pgrep -f 'cfasbx/(s|x)' >/dev/null 2>&1; then
if [ "$1" = "rep" ]; then
[ "$vwp" = yes ] || [ "$sop" = yes ] || [ "$vxp" = yes ] || [ "$ssp" = yes ] || [ "$vlp" = yes ] || [ "$vmp" = yes ] || [ "$hyp" = yes ] || [ "$tup" = yes ] || [ "$xhp" = yes ] || [ "$anp" = yes ] || [ "$arp" = yes ] || [ "$alns" = yes ] || { echo "提示：rep重置协议时，请在脚本前至少设置一个协议变量哦，再见！"; exit; }
fi
else
[ "$1" = "del" ] || [ "$vwp" = yes ] || [ "$sop" = yes ] || [ "$vxp" = yes ] || [ "$ssp" = yes ] || [ "$vlp" = yes ] || [ "$vmp" = yes ] || [ "$hyp" = yes ] || [ "$tup" = yes ] || [ "$xhp" = yes ] || [ "$anp" = yes ] || [ "$arp" = yes ] || [ "$alns" = yes ] || { echo "提示：未安装cfasbx脚本，请在脚本前至少设置一个协议变量哦，再见！💣"; exit; }
fi
if [ "$alns" = yes ]; then
CERT_NAME=skyca bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/acme-cert/main/acme.sh) || { echo "acme.sh 执行失败，停止安装，不继续装协议"; exit 1; }
if [ ! -s /root/skyca/cert.crt ] || [ ! -s /root/skyca/private.key ]; then
echo "acme.sh 执行后 /root/skyca 证书不存在，停止安装，不继续装协议"; exit 1
fi
fi
export uuid=${uuid:-''}
export port_vl_re=${vlpt:-''}
export port_vm_ws=${vmpt:-''}
export port_vw=${vwpt:-''}
export port_hy2=${hypt:-''}
export port_tu=${tupt:-''}
export port_xh=${xhpt:-''}
export port_vx=${vxpt:-''}
export port_an=${anpt:-''}
export port_ar=${arpt:-''}
export port_ss=${sspt:-''}
export port_so=${sopt:-''}
export ym_vl_re=${reym:-''}
export cdnym=${cdnym:-''}
export argo=${argo:-''}
export ARGO_DOMAIN=${agn:-''}
export ARGO_DOMAIN2=${agn2:-''}
export ARGO_AUTH=${agk:-''}
export agqc=${agqc:-''}
export hyym=${hyym:-''}
export cftk=${cftk:-''}
export ippz=${ippz:-''}
export warp=${warp:-''}
export name=${name:-''}
export oap=${oap:-''}
v46url="https://icanhazip.com"
cfasbxurl="https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh"
showmode(){
echo "主脚本：bash <(curl -Ls https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh) 或 bash <(wget -qO- https://raw.githubusercontent.com/skyroad19981001-hue/cfasbx/main/cfasbx.sh)"
echo "显示节点信息命令：cfasbx list 【或者】 主脚本 list"
echo "重置变量组命令：自定义各种协议变量组 cfasbx rep 【或者】 自定义各种协议变量组 主脚本 rep"
echo "更新脚本命令：原已安装的自定义各种协议变量组 主脚本 rep"
echo "更新Xray或Singbox内核命令：cfasbx upx或ups 【或者】 主脚本 upx或ups"
echo "更新Argo(cloudflared)命令：cfasbx upa [可选版本号] 【或者】 主脚本 upa [可选版本号]（只替换程序，不改密钥/域名/token）"
echo "重启脚本命令：cfasbx res 【或者】 主脚本 res"
echo "卸载脚本命令：cfasbx del 【或者】 主脚本 del"
echo "双栈VPS显示IPv4/IPv6节点配置命令：ippz=4或6 cfasbx list 【或者】 ippz=4或6 主脚本 list"
echo "双隧道命令：vmpt=VMess端口 vxpt=XHTTP端口 argo=\"vmpt+vxpt\" agn=XHTTP域名 agn2=VMess域名 agk=固定隧道token 主脚本 rep（面板ingress双域名各指对应本地端口）"
echo "---------------------------------------------------------"
echo
}
# 完整启动命令：安装/rep 成功时把本次参数存到 $HOME/cfasbx/startcmd.log，cfasbx list 直接显示，不用翻历史记录或记事本
savestartcmd(){
local v val cmd=""
for v in uuid vlpt vmpt vwpt hypt tupt xhpt vxpt anpt sspt arpt sopt warp reym cdnym argo agn agn2 agk agqc hyym cftk ippz name oap hyjpt sub subid subpt; do
val="${!v}"
[ -n "$val" ] && cmd="$cmd $v=\"$val\""
done
[ "$alns" = yes ] && cmd="$cmd alns=\"y\""
# 端口没传参时脚本会随机生成，用实际生效的端口为准
[ -z "$vxpt" ] && [ -n "$port_vx" ] && cmd="$cmd vxpt=$port_vx"
[ -z "$hypt" ] && [ -n "$port_hy2" ] && cmd="$cmd hypt=$port_hy2"
[ -z "$vmpt" ] && [ -n "$port_vm_ws" ] && cmd="$cmd vmpt=$port_vm_ws"
[ -z "$vwpt" ] && [ -n "$port_vw" ] && cmd="$cmd vwpt=$port_vw"
[ -z "$vlpt" ] && [ -n "$port_vl_re" ] && cmd="$cmd vlpt=$port_vl_re"
[ -z "$tupt" ] && [ -n "$port_tu" ] && cmd="$cmd tupt=$port_tu"
[ -z "$xhpt" ] && [ -n "$port_xh" ] && cmd="$cmd xhpt=$port_xh"
[ -z "$uuid" ] && [ -s "$HOME/cfasbx/uuid" ] && cmd="$cmd uuid=\"$(cat $HOME/cfasbx/uuid)\""
[ -n "$cmd" ] && echo "${cmd# } bash <(curl -Ls $cfasbxurl) rep" > "$HOME/cfasbx/startcmd.log"
}
# cfasbx list 显示完整启动命令；老安装没有保存过时，按已保存文件重建（hyjpt 等未记录参数不在内）
showstartcmd(){
if [ -s "$HOME/cfasbx/startcmd.log" ]; then
echo "**********************************************************"
echo "完整启动命令（直接复制可重复执行）："
cat "$HOME/cfasbx/startcmd.log"
echo "**********************************************************"
else
local cmd="" vlvm ap
[ -s "$HOME/cfasbx/uuid" ] && cmd="$cmd uuid=\"$(cat $HOME/cfasbx/uuid)\""
[ -s "$HOME/cfasbx/port_vx" ] && cmd="$cmd vxpt=$(cat $HOME/cfasbx/port_vx)"
[ -s "$HOME/cfasbx/port_hy2" ] && cmd="$cmd hypt=$(cat $HOME/cfasbx/port_hy2)"
[ -s "$HOME/cfasbx/port_vm_ws" ] && cmd="$cmd vmpt=$(cat $HOME/cfasbx/port_vm_ws)"
[ -s "$HOME/cfasbx/port_vw" ] && cmd="$cmd vwpt=$(cat $HOME/cfasbx/port_vw)"
[ -s "$HOME/cfasbx/name" ] && cmd="$cmd name=\"$(cat $HOME/cfasbx/name)\""
[ -s "$HOME/cfasbx/sbargoym.log" ] && cmd="$cmd agn=\"$(cat $HOME/cfasbx/sbargoym.log)\""
[ -s "$HOME/cfasbx/sbargoym2.log" ] && cmd="$cmd agn2=\"$(cat $HOME/cfasbx/sbargoym2.log)\""
[ -s "$HOME/cfasbx/sbargotoken.log" ] && cmd="$cmd agk=\"$(cat $HOME/cfasbx/sbargotoken.log)\""
vlvm=$(cat "$HOME/cfasbx/vlvm" 2>/dev/null)
case "$vlvm" in
Vmess) cmd="$cmd argo=\"vmpt\"" ;;
Vless) cmd="$cmd argo=\"vwpt\"" ;;
Vlessxh) cmd="$cmd argo=\"vxpt\"" ;;
Vmessxh) cmd="$cmd argo=\"vmpt+vxpt\"" ;;
esac
ap=$(cat "$HOME/cfasbx/argoproto" 2>/dev/null)
[ "$ap" = dual ] || [ "$ap" = quic ] && cmd="$cmd agqc=\"$ap\""
[ -s "$HOME/cfasbx/subtoken.log" ] && cmd="$cmd sub=\"y\" subid=\"$(cat $HOME/cfasbx/subtoken.log)\""
[ -s "$HOME/cfasbx/subport.log" ] && cmd="$cmd subpt=$(cat $HOME/cfasbx/subport.log)"
if [ -n "$cmd" ]; then
echo "**********************************************************"
echo "完整启动命令（按已保存文件重建；hyjpt 等未记录参数不在内，下次 rep 后自动保存完整版）："
echo "${cmd# } bash <(curl -Ls $cfasbxurl) rep"
echo "**********************************************************"
fi
fi
}
echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
echo "当前版本：V26.12.23"
echo "~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~"
hostname=$(uname -a | awk '{print $2}')
op=$(cat /etc/redhat-release 2>/dev/null || cat /etc/os-release 2>/dev/null | grep -i pretty_name | cut -d \" -f2)
[ -z "$(systemd-detect-virt 2>/dev/null)" ] && vi=$(virt-what 2>/dev/null) || vi=$(systemd-detect-virt 2>/dev/null)
case $(uname -m) in
arm64|aarch64) cpu=arm64;;
amd64|x86_64) cpu=amd64;;
*) echo "目前脚本不支持$(uname -m)架构" && exit
esac
if [ "$1" != "del" ]; then
mkdir -p "$HOME/cfasbx"
if [ ! -f sbx_update ]; then
echo "执行必要的脚本依赖中，请稍等10秒……"
if command -v apk >/dev/null 2>&1; then
apk update >/dev/null 2>&1 && apk add --no-cache bash busybox-extras gcompat libc6-compat iptables unzip >/dev/null 2>&1
elif command -v apt >/dev/null 2>&1; then
export DEBIAN_FRONTEND=noninteractive
printf 'iptables-persistent iptables-persistent/autosave_v4 boolean true\niptables-persistent iptables-persistent/autosave_v6 boolean true\n' | debconf-set-selections
apt update >/dev/null 2>&1 && apt install -y busybox coreutils util-linux iptables iptables-persistent cron unzip >/dev/null 2>&1
fi
touch sbx_update
fi
fi
v4v6(){
v4=$( (command -v curl >/dev/null 2>&1 && curl -s4m5 -k "$v46url" 2>/dev/null) || (command -v wget >/dev/null 2>&1 && timeout 3 wget -4 --tries=2 -qO- "$v46url" 2>/dev/null) )
v6=$( (command -v curl >/dev/null 2>&1 && curl -s6m5 -k "$v46url" 2>/dev/null) || (command -v wget >/dev/null 2>&1 && timeout 3 wget -6 --tries=2 -qO- "$v46url" 2>/dev/null) )
v4dq=$( (command -v curl >/dev/null 2>&1 && curl -s4m5 -k https://myip.ipip.net/ | awk -F'来自于：' '{print $2}' 2>/dev/null) || (command -v wget >/dev/null 2>&1 && timeout 3 wget -4 --tries=2 -qO- https://myip.ipip.net/ | awk -F'来自于：' '{print $2}' 2>/dev/null) )
v6dq=$( (command -v curl >/dev/null 2>&1 && curl -s6m5 -k https://ip.fm | sed -n 's/.*Location: //p' 2>/dev/null) || (command -v wget >/dev/null 2>&1 && timeout 3 wget -6 --tries=2 -qO- https://ip.fm | grep '<span class="has-text-grey-light">Location:' | tail -n1 | sed -E 's/.*>Location: <\/span>([^<]+)<.*/\1/' 2>/dev/null) )
}
warpsx(){
warpurl=$( (command -v curl >/dev/null 2>&1 && curl -sm5 -k https://warp.xijp.eu.org 2>/dev/null) || (command -v wget >/dev/null 2>&1 && timeout 3 wget --tries=2 -qO- https://warp.xijp.eu.org 2>/dev/null) )
if [ -z "$warpurl" ] || printf '%s' "$warpurl" | grep -q html; then
wpv6='2606:4700:110:8d8d:1845:c39f:2dd5:a03a'
pvk='52cuYFgCJXp0LAq7+nWJIbCXXgU9eGggOc+Hlfz5u6A='
res='[215, 69, 233]'
else
pvk=$(echo "$warpurl" | awk -F'：' '/Private_key/{print $2}' | xargs)
wpv6=$(echo "$warpurl" | awk -F'：' '/IPV6/{print $2}' | xargs)
res=$(echo "$warpurl" | awk -F'：' '/reserved/{print $2}' | xargs)
fi
if [ -n "$name" ]; then
sxname=$name-
echo "$sxname" > "$HOME/cfasbx/name"
echo
echo "所有节点名称前缀：$name"
fi
v4v6
if echo "$v6" | grep -q '^2a09' || echo "$v4" | grep -q '^104.28'; then
s1outtag=direct; s2outtag=direct; x1outtag=direct; x2outtag=direct; xip='"::/0", "0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warpargo
echo; echo "请注意：你已安装了warp"
else
if [ "$wap" != yes ]; then
s1outtag=direct; s2outtag=direct; x1outtag=direct; x2outtag=direct; xip='"::/0", "0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warpargo
else
case "$warp" in
""|sx|xs) s1outtag=warp-out; s2outtag=warp-out; x1outtag=warp-out; x2outtag=warp-out; xip='"::/0", "0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warp ;;
s ) s1outtag=warp-out; s2outtag=warp-out; x1outtag=direct; x2outtag=direct; xip='"::/0", "0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warp ;;
s4) s1outtag=warp-out; s2outtag=direct; x1outtag=direct; x2outtag=direct; xip='"::/0", "0.0.0.0/0"'; sip='"0.0.0.0/0"'; wap=warp ;;
s6) s1outtag=warp-out; s2outtag=direct; x1outtag=direct; x2outtag=direct; xip='"::/0", "0.0.0.0/0"'; sip='"::/0"'; wap=warp ;;
x ) s1outtag=direct; s2outtag=direct; x1outtag=warp-out; x2outtag=warp-out; xip='"::/0", "0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warp ;;
x4) s1outtag=direct; s2outtag=direct; x1outtag=warp-out; x2outtag=direct; xip='"0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warp ;;
x6) s1outtag=direct; s2outtag=direct; x1outtag=warp-out; x2outtag=direct; xip='"::/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warp ;;
s4x4|x4s4) s1outtag=warp-out; s2outtag=direct; x1outtag=warp-out; x2outtag=direct; xip='"0.0.0.0/0"'; sip='"0.0.0.0/0"'; wap=warp ;;
s4x6|x6s4) s1outtag=warp-out; s2outtag=direct; x1outtag=warp-out; x2outtag=direct; xip='"::/0"'; sip='"0.0.0.0/0"'; wap=warp ;;
s6x4|x4s6) s1outtag=warp-out; s2outtag=direct; x1outtag=warp-out; x2outtag=direct; xip='"0.0.0.0/0"'; sip='"::/0"'; wap=warp ;;
s6x6|x6s6) s1outtag=warp-out; s2outtag=direct; x1outtag=warp-out; x2outtag=direct; xip='"::/0"'; sip='"::/0"'; wap=warp ;;
sx4|x4s) s1outtag=warp-out; s2outtag=warp-out; x1outtag=warp-out; x2outtag=direct; xip='"0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warp ;;
sx6|x6s) s1outtag=warp-out; s2outtag=warp-out; x1outtag=warp-out; x2outtag=direct; xip='"::/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warp ;;
xs4|s4x) s1outtag=warp-out; s2outtag=direct; x1outtag=warp-out; x2outtag=warp-out; xip='"::/0", "0.0.0.0/0"'; sip='"0.0.0.0/0"'; wap=warp ;;
xs6|s6x) s1outtag=warp-out; s2outtag=direct; x1outtag=warp-out; x2outtag=warp-out; xip='"::/0", "0.0.0.0/0"'; sip='"::/0"'; wap=warp ;;
* ) s1outtag=direct; s2outtag=direct; x1outtag=direct; x2outtag=direct; xip='"::/0", "0.0.0.0/0"'; sip='"::/0", "0.0.0.0/0"'; wap=warpargo ;;
esac
fi
fi
case "$warp" in *x4*) wxryx='ForceIPv4' ;; *x6*) wxryx='ForceIPv6' ;; *) wxryx='ForceIPv6v4' ;; esac
if command -v curl >/dev/null 2>&1; then
curl -s4m5 -k "$v46url" >/dev/null 2>&1 && v4_ok=true
elif command -v wget >/dev/null 2>&1; then
timeout 3 wget -4 --tries=2 -qO- "$v46url" >/dev/null 2>&1 && v4_ok=true
fi
if command -v curl >/dev/null 2>&1; then
curl -s6m5 -k "$v46url" >/dev/null 2>&1 && v6_ok=true
elif command -v wget >/dev/null 2>&1; then
timeout 3 wget -6 --tries=2 -qO- "$v46url" >/dev/null 2>&1 && v6_ok=true
fi
if [ "$v4_ok" = true ] && [ "$v6_ok" = true ]; then
case "$warp" in *s4*) sbyx='prefer_ipv4' ;; *) sbyx='prefer_ipv6' ;; esac
case "$warp" in *x4*) xryx='ForceIPv4v6' ;; *x*) xryx='ForceIPv6v4' ;; *) xryx='ForceIPv4v6' ;; esac
elif [ "$v4_ok" = true ] && [ "$v6_ok" != true ]; then
case "$warp" in *s4*|x) sbyx='ipv4_only' ;; *) sbyx='prefer_ipv6' ;; esac
case "$warp" in *x4*) xryx='ForceIPv4' ;; *x*) xryx='ForceIPv6v4' ;; *) xryx='ForceIPv4v6' ;; esac
elif [ "$v4_ok" != true ] && [ "$v6_ok" = true ]; then
case "$warp" in *s6*|x) sbyx='ipv6_only' ;; *) sbyx='prefer_ipv4' ;; esac
case "$warp" in *x6*) xryx='ForceIPv6' ;; *x*) xryx='ForceIPv4v6' ;; *) xryx='ForceIPv6v4' ;; esac
fi
}
upxray(){
# 写临时脚本执行，避免 bash <(...) 方式运行时 stdin/fd 冲突
xray_tmpsh="/tmp/xray_dl_$$.sh"
cat > "$xray_tmpsh" << 'XRAYEOF'
#!/bin/sh
xray_api="https://api.github.com/repos/XTLS/Xray-core/releases/latest"
if command -v curl >/dev/null 2>&1; then
  xray_json=$(curl -sm10 "$xray_api")
elif command -v wget >/dev/null 2>&1; then
  xray_json=$(timeout 10 wget -qO- "$xray_api")
fi
echo "$xray_json" | grep '"tag_name"' | head -1 | sed 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v*\([^"]*\)".*/\1/'
XRAYEOF
chmod +x "$xray_tmpsh"
xray_latest=$(sh "$xray_tmpsh")
rm -f "$xray_tmpsh"
xray_latest=$(echo "$xray_latest" | sed 's/^v//')
if [ -z "$xray_latest" ]; then
  echo "警告：无法获取Xray官方最新版本号，跳过更新，继续使用当前版本"
  return 0
fi
xray_current=$("$HOME/cfasbx/xray" version 2>/dev/null | awk '/^Xray/{print $2}' | sed 's/^v//')
if [ -n "$xray_current" ] && [ "$xray_current" = "$xray_latest" ]; then
  echo "Xray已是最新版本：$xray_current，无需更新"
  sbcore="$xray_current"
  return 0
fi
echo "Xray当前版本：${xray_current:-未安装}，最新版本：$xray_latest，开始下载……"
case "$cpu" in
  amd64) xray_arch="64" ;;
  arm64) xray_arch="arm64-v8a" ;;
  *) echo "不支持的架构：$cpu" && return 1 ;;
esac
xray_url="https://github.com/XTLS/Xray-core/releases/download/v${xray_latest}/Xray-linux-${xray_arch}.zip"
out_zip="/tmp/xray-latest.zip"
out="$HOME/cfasbx/xray"
rm -f "$out_zip"
xray_dlsh="/tmp/xray_fetch_$$.sh"
cat > "$xray_dlsh" << DLEOF
#!/bin/sh
if command -v curl >/dev/null 2>&1; then
  curl -Lo "$out_zip" -# --retry 2 "$xray_url"
elif command -v wget >/dev/null 2>&1; then
  wget -O "$out_zip" --tries=2 "$xray_url"
fi
DLEOF
chmod +x "$xray_dlsh"
sh "$xray_dlsh"
rm -f "$xray_dlsh"
if [ ! -s "$out_zip" ]; then
  echo "警告：Xray下载失败，继续使用当前版本"
  rm -f "$out_zip"
  return 0
fi
xray_tmpdir="/tmp/xray_extract_$$"
mkdir -p "$xray_tmpdir"
unzip -qo "$out_zip" -d "$xray_tmpdir" 2>/dev/null
extracted=$(find "$xray_tmpdir" -name "xray" -type f 2>/dev/null | head -1)
if [ -z "$extracted" ]; then
  echo "警告：Xray解压失败，继续使用当前版本"
  rm -f "$out_zip"
  rm -rf "$xray_tmpdir"
  return 0
fi
mv "$extracted" "$out"
chmod +x "$out"
rm -f "$out_zip"
rm -rf "$xray_tmpdir"
sbcore=$("$HOME/cfasbx/xray" version 2>/dev/null | awk '/^Xray/{print $2}' | sed 's/^v//')
echo "已安装Xray官方正式版内核：$sbcore"
}
upsingbox(){
# 写临时脚本执行，避免 bash <(...) 方式运行时 stdin/fd 冲突
sbx_tmpsh="/tmp/sbx_dl_$$.sh"
cat > "$sbx_tmpsh" << 'SBXEOF'
#!/bin/sh
sbx_api="https://api.github.com/repos/SagerNet/sing-box/releases/latest"
if command -v curl >/dev/null 2>&1; then
  sbx_json=$(curl -sm10 "$sbx_api")
elif command -v wget >/dev/null 2>&1; then
  sbx_json=$(timeout 10 wget -qO- "$sbx_api")
fi
echo "$sbx_json" | grep '"tag_name"' | head -1 | sed 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v*\([^"]*\)".*/\1/'
SBXEOF
chmod +x "$sbx_tmpsh"
sbx_latest=$(sh "$sbx_tmpsh")
rm -f "$sbx_tmpsh"
# 去掉可能残留的 v 前缀
sbx_latest=$(echo "$sbx_latest" | sed 's/^v//')
if [ -z "$sbx_latest" ]; then
  echo "警告：无法获取Sing-box官方最新版本号，跳过更新，继续使用当前版本"
  return 0
fi
# 读取本地版本，统一去掉 v 前缀
sbx_current=$("$HOME/cfasbx/sing-box" version 2>/dev/null | awk '/version/{print $NF}' | sed 's/^v//')
if [ -n "$sbx_current" ] && [ "$sbx_current" = "$sbx_latest" ]; then
  echo "Sing-box已是最新版本：$sbx_current，无需更新"
  sbcore="$sbx_current"
  return 0
fi
echo "Sing-box当前版本：${sbx_current:-未安装}，最新版本：$sbx_latest，开始下载……"
case "$cpu" in
  amd64) sbx_arch="amd64" ;;
  arm64) sbx_arch="arm64" ;;
  *) echo "不支持的架构：$cpu" && return 1 ;;
esac
sbx_url="https://github.com/SagerNet/sing-box/releases/download/v${sbx_latest}/sing-box-${sbx_latest}-linux-${sbx_arch}.tar.gz"
out_tar="/tmp/sing-box-latest.tar.gz"
out="$HOME/cfasbx/sing-box"
rm -f "$out_tar"
# 同样用临时脚本执行下载，避免 fd 污染
sbx_dlsh="/tmp/sbx_fetch_$$.sh"
cat > "$sbx_dlsh" << DLEOF
#!/bin/sh
if command -v curl >/dev/null 2>&1; then
  curl -Lo "$out_tar" -# --retry 2 "$sbx_url"
elif command -v wget >/dev/null 2>&1; then
  wget -O "$out_tar" --tries=2 "$sbx_url"
fi
DLEOF
chmod +x "$sbx_dlsh"
sh "$sbx_dlsh"
rm -f "$sbx_dlsh"
if [ ! -s "$out_tar" ]; then
  echo "警告：Sing-box下载失败，继续使用当前版本"
  rm -f "$out_tar"
  return 0
fi
sbx_tmpdir="/tmp/sbx_extract_$$"
mkdir -p "$sbx_tmpdir"
tar -xzf "$out_tar" -C "$sbx_tmpdir" 2>/dev/null
extracted=$(find "$sbx_tmpdir" -name "sing-box" -type f 2>/dev/null | head -1)
if [ -z "$extracted" ]; then
  echo "警告：Sing-box解压失败，继续使用当前版本"
  rm -f "$out_tar"
  rm -rf "$sbx_tmpdir"
  return 0
fi
mv "$extracted" "$out"
chmod +x "$out"
rm -f "$out_tar"
rm -rf "$sbx_tmpdir"
sbcore=$("$HOME/cfasbx/sing-box" version 2>/dev/null | awk '/version/{print $NF}' | sed 's/^v//')
echo "已安装Sing-box官方正式版内核：$sbcore"
}
insuuid(){
if [ -z "$uuid" ] && [ ! -e "$HOME/cfasbx/uuid" ]; then
if [ -e "$HOME/cfasbx/sing-box" ]; then
uuid=$("$HOME/cfasbx/sing-box" generate uuid)
else
uuid=$("$HOME/cfasbx/xray" uuid)
fi
echo "$uuid" > "$HOME/cfasbx/uuid"
elif [ -n "$uuid" ]; then
echo "$uuid" > "$HOME/cfasbx/uuid"
fi
uuid=$(cat "$HOME/cfasbx/uuid")
echo "UUID密码：$uuid"
}
installxray(){
echo
echo "=========启用xray内核========="
mkdir -p "$HOME/cfasbx/xrk"
if [ ! -e "$HOME/cfasbx/xray" ]; then
upxray
fi
cat > "$HOME/cfasbx/xr.json" <<EOF
{
  "log": {
  "loglevel": "none"
  },
  "inbounds": [
EOF
insuuid
if [ -n "$xhp" ] || [ -n "$vlp" ]; then
if [ -z "$ym_vl_re" ]; then
ym_vl_re=apple.com
fi
echo "$ym_vl_re" > "$HOME/cfasbx/ym_vl_re"
echo "Reality域名：$ym_vl_re"
if [ ! -e "$HOME/cfasbx/xrk/private_key" ]; then
key_pair=$("$HOME/cfasbx/xray" x25519)
private_key=$(echo "$key_pair" | awk -F':' '/PrivateKey/ {print $2}' | xargs)
public_key=$(echo "$key_pair" | awk -F':' '/Password/ {print $2}' | xargs)
short_id=$(date +%s%N | sha256sum | cut -c 1-8)
echo "$private_key" > "$HOME/cfasbx/xrk/private_key"
echo "$public_key" > "$HOME/cfasbx/xrk/public_key"
echo "$short_id" > "$HOME/cfasbx/xrk/short_id"
fi
private_key_x=$(cat "$HOME/cfasbx/xrk/private_key")
public_key_x=$(cat "$HOME/cfasbx/xrk/public_key")
short_id_x=$(cat "$HOME/cfasbx/xrk/short_id")
fi
if [ -n "$xhp" ] || [ -n "$vxp" ] || [ -n "$vwp" ]; then
if [ ! -e "$HOME/cfasbx/xrk/dekey" ]; then
vlkey=$("$HOME/cfasbx/xray" vlessenc)
dekey=$(echo "$vlkey" | grep '"decryption":' | sed -n '2p' | cut -d' ' -f2- | tr -d '"')
enkey=$(echo "$vlkey" | grep '"encryption":' | sed -n '2p' | cut -d' ' -f2- | tr -d '"')
echo "$dekey" > "$HOME/cfasbx/xrk/dekey"
echo "$enkey" > "$HOME/cfasbx/xrk/enkey"
fi
dekey=$(cat "$HOME/cfasbx/xrk/dekey")
enkey=$(cat "$HOME/cfasbx/xrk/enkey")
fi

if [ -n "$xhp" ]; then
xhp=xhpt
if [ -z "$port_xh" ] && [ ! -e "$HOME/cfasbx/port_xh" ]; then
port_xh=$(shuf -i 10000-65535 -n 1)
echo "$port_xh" > "$HOME/cfasbx/port_xh"
elif [ -n "$port_xh" ]; then
echo "$port_xh" > "$HOME/cfasbx/port_xh"
fi
port_xh=$(cat "$HOME/cfasbx/port_xh")
echo "Vless-xhttp-reality-enc端口：$port_xh"
cat >> "$HOME/cfasbx/xr.json" <<EOF
    {
      "tag":"xhttp-reality",
      "listen": "::",
      "port": ${port_xh},
      "protocol": "vless",
      "settings": {
        "clients": [
          {
            "id": "${uuid}",
            "flow": "xtls-rprx-vision"
          }
        ],
        "decryption": "${dekey}"
      },
      "streamSettings": {
        "network": "xhttp",
        "security": "reality",
        "realitySettings": {
          "fingerprint": "chrome",
          "target": "${ym_vl_re}:443",
          "serverNames": [
            "${ym_vl_re}"
          ],
          "privateKey": "$private_key_x",
          "shortIds": ["$short_id_x"]
        },
        "xhttpSettings": {
          "host": "",
          "path": "${uuid}-xh",
          "mode": "auto"
        }
      },
      "sniffing": {
        "enabled": true,
        "destOverride": ["http", "tls", "quic"],
        "metadataOnly": false
      }
    },
EOF
else
xhp=xhptargo
fi
if [ -n "$vxp" ]; then
vxp=vxpt
if [ -z "$port_vx" ] && [ ! -e "$HOME/cfasbx/port_vx" ]; then
port_vx=$(shuf -i 10000-65535 -n 1)
echo "$port_vx" > "$HOME/cfasbx/port_vx"
elif [ -n "$port_vx" ]; then
echo "$port_vx" > "$HOME/cfasbx/port_vx"
fi
port_vx=$(cat "$HOME/cfasbx/port_vx")
echo "Vless-xhttp-enc端口：$port_vx"
if [ -n "$cdnym" ]; then
echo "$cdnym" > "$HOME/cfasbx/cdnym"
echo "80系CDN或者回源CDN的host域名 (确保IP已解析在CF域名)：$cdnym"
fi
cat >> "$HOME/cfasbx/xr.json" <<EOF
    {
      "tag":"vless-xhttp",
      "listen": "::",
      "port": ${port_vx},
      "protocol": "vless",
      "settings": {
        "clients": [
          {
            "id": "${uuid}",
            "flow": "xtls-rprx-vision"
          }
        ],
        "decryption": "${dekey}"
      },
      "streamSettings": {
        "network": "xhttp",
        "xhttpSettings": {
          "host": "",
          "path": "${uuid}-vx",
          "mode": "auto"
        }
      },
        "sniffing": {
        "enabled": true,
        "destOverride": ["http", "tls", "quic"],
        "metadataOnly": false
      }
    },
EOF
else
vxp=vxptargo
fi
if [ -n "$vwp" ]; then
vwp=vwpt
if [ -z "$port_vw" ] && [ ! -e "$HOME/cfasbx/port_vw" ]; then
port_vw=$(shuf -i 10000-65535 -n 1)
echo "$port_vw" > "$HOME/cfasbx/port_vw"
elif [ -n "$port_vw" ]; then
echo "$port_vw" > "$HOME/cfasbx/port_vw"
fi
port_vw=$(cat "$HOME/cfasbx/port_vw")
echo "Vless-ws-enc端口：$port_vw"
if [ -n "$cdnym" ]; then
echo "$cdnym" > "$HOME/cfasbx/cdnym"
echo "80系CDN或者回源CDN的host域名 (确保IP已解析在CF域名)：$cdnym"
fi
cat >> "$HOME/cfasbx/xr.json" <<EOF
    {
      "tag":"vless-ws",
      "listen": "::",
      "port": ${port_vw},
      "protocol": "vless",
      "settings": {
        "clients": [
          {
            "id": "${uuid}",
            "flow": "xtls-rprx-vision"
          }
        ],
        "decryption": "${dekey}"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {
          "path": "${uuid}-vw"
        }
      },
        "sniffing": {
        "enabled": true,
        "destOverride": ["http", "tls", "quic"],
        "metadataOnly": false
      }
    },
EOF
else
vwp=vwptargo
fi
if [ -n "$vlp" ]; then
vlp=vlpt
if [ -z "$port_vl_re" ] && [ ! -e "$HOME/cfasbx/port_vl_re" ]; then
port_vl_re=$(shuf -i 10000-65535 -n 1)
echo "$port_vl_re" > "$HOME/cfasbx/port_vl_re"
elif [ -n "$port_vl_re" ]; then
echo "$port_vl_re" > "$HOME/cfasbx/port_vl_re"
fi
port_vl_re=$(cat "$HOME/cfasbx/port_vl_re")
echo "Vless-tcp-reality-v端口：$port_vl_re"
cat >> "$HOME/cfasbx/xr.json" <<EOF
        {
            "tag":"reality-vision",
            "listen": "::",
            "port": $port_vl_re,
            "protocol": "vless",
            "settings": {
                "clients": [
                    {
                        "id": "${uuid}",
                        "flow": "xtls-rprx-vision"
                    }
                ],
                "decryption": "none"
            },
            "streamSettings": {
                "network": "tcp",
                "security": "reality",
                "realitySettings": {
                    "fingerprint": "chrome",
                    "dest": "${ym_vl_re}:443",
                    "serverNames": [
                      "${ym_vl_re}"
                    ],
                    "privateKey": "$private_key_x",
                    "shortIds": ["$short_id_x"]
                }
            },
          "sniffing": {
          "enabled": true,
          "destOverride": ["http", "tls", "quic"],
          "metadataOnly": false
      }
    },  
EOF
else
vlp=vlptargo
fi
}

installsb(){
echo
echo "=========启用Sing-box内核========="
upsingbox
cat > "$HOME/cfasbx/sb.json" <<EOF
{
"log": {
    "disabled": false,
    "level": "info",
    "timestamp": true
  },
  "inbounds": [
EOF
insuuid
command -v openssl >/dev/null 2>&1 && openssl ecparam -genkey -name prime256v1 -out "$HOME/cfasbx/private.key" >/dev/null 2>&1
command -v openssl >/dev/null 2>&1 && openssl req -new -x509 -days 36500 -key "$HOME/cfasbx/private.key" -out "$HOME/cfasbx/cert.pem" -subj "/CN=www.bing.com" >/dev/null 2>&1
if [ ! -f "$HOME/cfasbx/private.key" ]; then
openssl req -x509 -nodes -newkey ec:<(openssl ecparam -name prime256v1) -keyout "$HOME/cfasbx/private.key" -out "$HOME/cfasbx/cert.pem" -subj "/CN=www.bing.com" -days 36500 >/dev/null 2>&1
fi
hy2crt="$HOME/cfasbx/cert.pem"; hy2key="$HOME/cfasbx/private.key"
if [ -n "$hyp" ] && [ -n "$hyym" ] && [ -n "$cftk" ]; then
echo "申请Hysteria2正式证书（ACME DNS-01 / Cloudflare）：$hyym"
rm -f "$HOME/cfasbx/hy2.crt" "$HOME/cfasbx/hy2.key"
[ -x "$HOME/.acme.sh/acme.sh" ] || (curl -sL https://get.acme.sh | sh >/dev/null 2>&1)
if [ -x "$HOME/.acme.sh/acme.sh" ]; then
export CF_Token="$cftk"
"$HOME/.acme.sh/acme.sh" --set-default-ca --server letsencrypt >/dev/null 2>&1
"$HOME/.acme.sh/acme.sh" --issue --dns dns_cf -d "$hyym" --keylength ec-256 --server letsencrypt >/dev/null 2>&1
"$HOME/.acme.sh/acme.sh" --install-cert -d "$hyym" --ecc --fullchain-file "$HOME/cfasbx/hy2.crt" --key-file "$HOME/cfasbx/hy2.key" --reloadcmd "systemctl restart sb >/dev/null 2>&1 || rc-service sb restart >/dev/null 2>&1 || true" >/dev/null 2>&1
fi
if [ -s "$HOME/cfasbx/hy2.crt" ] && [ -s "$HOME/cfasbx/hy2.key" ]; then
hy2crt="$HOME/cfasbx/hy2.crt"; hy2key="$HOME/cfasbx/hy2.key"
echo "$hyym" > "$HOME/cfasbx/hyym"
echo "Hysteria2正式证书申请成功，到期前由acme.sh自动续期"
else
rm -f "$HOME/cfasbx/hyym"
echo "Hysteria2正式证书申请失败，已回退为自签证书（请检查域名是否在Cloudflare、Token权限是否为Zone.DNS编辑）"
fi
else
rm -f "$HOME/cfasbx/hyym"
fi
if [ -s /root/skyca/cert.crt ] && [ -s /root/skyca/private.key ]; then
hy2crt=/root/skyca/cert.crt; hy2key=/root/skyca/private.key
[ -s /root/skyca/ca.log ] && cat /root/skyca/ca.log > "$HOME/cfasbx/hyym"
echo "Hysteria2直接调用 /root/skyca 证书"
fi
if [ -n "$hyp" ]; then
hyp=hypt
if [ -z "$port_hy2" ] && [ ! -e "$HOME/cfasbx/port_hy2" ]; then
port_hy2=$(shuf -i 10000-65535 -n 1)
echo "$port_hy2" > "$HOME/cfasbx/port_hy2"
elif [ -n "$port_hy2" ]; then
echo "$port_hy2" > "$HOME/cfasbx/port_hy2"
fi
port_hy2=$(cat "$HOME/cfasbx/port_hy2")
echo "Hysteria2端口：$port_hy2"
cat >> "$HOME/cfasbx/sb.json" <<EOF
    {
        "type": "hysteria2",
        "tag": "hy2-sb",
        "listen": "::",
        "listen_port": ${port_hy2},
        "users": [
            {
                "password": "${uuid}"
            }
        ],
        "ignore_client_bandwidth":false,
        "tls": {
            "enabled": true,
            "alpn": [
                "h3"
            ],
            "certificate_path": "${hy2crt}",
            "key_path": "${hy2key}"
        }
    },
EOF
else
hyp=hyptargo
fi
if [ -n "$tup" ]; then
tup=tupt
if [ -z "$port_tu" ] && [ ! -e "$HOME/cfasbx/port_tu" ]; then
port_tu=$(shuf -i 10000-65535 -n 1)
echo "$port_tu" > "$HOME/cfasbx/port_tu"
elif [ -n "$port_tu" ]; then
echo "$port_tu" > "$HOME/cfasbx/port_tu"
fi
port_tu=$(cat "$HOME/cfasbx/port_tu")
echo "Tuic端口：$port_tu"
cat >> "$HOME/cfasbx/sb.json" <<EOF
        {
            "type":"tuic",
            "tag": "tuic5-sb",
            "listen": "::",
            "listen_port": ${port_tu},
            "users": [
                {
                    "uuid": "${uuid}",
                    "password": "${uuid}"
                }
            ],
            "congestion_control": "bbr",
            "tls":{
                "enabled": true,
                "alpn": [
                    "h3"
                ],
                "certificate_path": "$HOME/cfasbx/cert.pem",
                "key_path": "$HOME/cfasbx/private.key"
            }
        },
EOF
else
tup=tuptargo
fi
if [ -n "$anp" ]; then
anp=anpt
if [ -z "$port_an" ] && [ ! -e "$HOME/cfasbx/port_an" ]; then
port_an=$(shuf -i 10000-65535 -n 1)
echo "$port_an" > "$HOME/cfasbx/port_an"
elif [ -n "$port_an" ]; then
echo "$port_an" > "$HOME/cfasbx/port_an"
fi
port_an=$(cat "$HOME/cfasbx/port_an")
echo "Anytls端口：$port_an"
cat >> "$HOME/cfasbx/sb.json" <<EOF
        {
            "type":"anytls",
            "tag":"anytls-sb",
            "listen":"::",
            "listen_port":${port_an},
            "users":[
                {
                  "password":"${uuid}"
                }
            ],
            "padding_scheme":[],
            "tls":{
                "enabled": true,
                "certificate_path": "$HOME/cfasbx/cert.pem",
                "key_path": "$HOME/cfasbx/private.key"
            }
        },
EOF
else
anp=anptargo
fi
if [ -n "$arp" ]; then
arp=arpt
if [ -z "$ym_vl_re" ]; then
ym_vl_re=apple.com
fi
echo "$ym_vl_re" > "$HOME/cfasbx/ym_vl_re"
echo "Reality域名：$ym_vl_re"
mkdir -p "$HOME/cfasbx/sbk"
if [ ! -e "$HOME/cfasbx/sbk/private_key" ]; then
key_pair=$("$HOME/cfasbx/sing-box" generate reality-keypair)
private_key=$(echo "$key_pair" | awk '/PrivateKey/ {print $2}' | tr -d '"')
public_key=$(echo "$key_pair" | awk '/PublicKey/ {print $2}' | tr -d '"')
short_id=$("$HOME/cfasbx/sing-box" generate rand --hex 4)
echo "$private_key" > "$HOME/cfasbx/sbk/private_key"
echo "$public_key" > "$HOME/cfasbx/sbk/public_key"
echo "$short_id" > "$HOME/cfasbx/sbk/short_id"
fi
private_key_s=$(cat "$HOME/cfasbx/sbk/private_key")
public_key_s=$(cat "$HOME/cfasbx/sbk/public_key")
short_id_s=$(cat "$HOME/cfasbx/sbk/short_id")
if [ -z "$port_ar" ] && [ ! -e "$HOME/cfasbx/port_ar" ]; then
port_ar=$(shuf -i 10000-65535 -n 1)
echo "$port_ar" > "$HOME/cfasbx/port_ar"
elif [ -n "$port_ar" ]; then
echo "$port_ar" > "$HOME/cfasbx/port_ar"
fi
port_ar=$(cat "$HOME/cfasbx/port_ar")
echo "Any-Reality端口：$port_ar"
cat >> "$HOME/cfasbx/sb.json" <<EOF
        {
            "type":"anytls",
            "tag":"anyreality-sb",
            "listen":"::",
            "listen_port":${port_ar},
            "users":[
                {
                  "password":"${uuid}"
                }
            ],
            "padding_scheme":[],
            "tls": {
            "enabled": true,
            "server_name": "${ym_vl_re}",
             "reality": {
              "enabled": true,
              "handshake": {
              "server": "${ym_vl_re}",
              "server_port": 443
             },
             "private_key": "$private_key_s",
             "short_id": ["$short_id_s"]
            }
          }
        },
EOF
else
arp=arptargo
fi
if [ -n "$ssp" ]; then
ssp=sspt
if [ ! -e "$HOME/cfasbx/sskey" ]; then
sskey=$("$HOME/cfasbx/sing-box" generate rand 16 --base64)
echo "$sskey" > "$HOME/cfasbx/sskey"
fi
if [ -z "$port_ss" ] && [ ! -e "$HOME/cfasbx/port_ss" ]; then
port_ss=$(shuf -i 10000-65535 -n 1)
echo "$port_ss" > "$HOME/cfasbx/port_ss"
elif [ -n "$port_ss" ]; then
echo "$port_ss" > "$HOME/cfasbx/port_ss"
fi
sskey=$(cat "$HOME/cfasbx/sskey")
port_ss=$(cat "$HOME/cfasbx/port_ss")
echo "Shadowsocks-2022端口：$port_ss"
cat >> "$HOME/cfasbx/sb.json" <<EOF
        {
            "type": "shadowsocks",
            "tag":"ss-2022",
            "listen": "::",
            "listen_port": $port_ss,
            "method": "2022-blake3-aes-128-gcm",
            "password": "$sskey"
    },  
EOF
else
ssp=ssptargo
fi
}

xrsbvm(){
if [ -n "$vmp" ]; then
vmp=vmpt
if [ -z "$port_vm_ws" ] && [ ! -e "$HOME/cfasbx/port_vm_ws" ]; then
port_vm_ws=$(shuf -i 10000-65535 -n 1)
echo "$port_vm_ws" > "$HOME/cfasbx/port_vm_ws"
elif [ -n "$port_vm_ws" ]; then
echo "$port_vm_ws" > "$HOME/cfasbx/port_vm_ws"
fi
port_vm_ws=$(cat "$HOME/cfasbx/port_vm_ws")
echo "Vmess-ws端口：$port_vm_ws"
if [ -n "$cdnym" ]; then
echo "$cdnym" > "$HOME/cfasbx/cdnym"
echo "80系CDN或者回源CDN的host域名 (确保IP已解析在CF域名)：$cdnym"
fi
if [ -e "$HOME/cfasbx/xr.json" ]; then
cat >> "$HOME/cfasbx/xr.json" <<EOF
        {
            "tag": "vmess-xr",
            "listen": "::",
            "port": ${port_vm_ws},
            "protocol": "vmess",
            "settings": {
                "clients": [
                    {
                        "id": "${uuid}"
                    }
                ]
            },
            "streamSettings": {
                "network": "ws",
                "security": "none",
                "wsSettings": {
                  "path": "${uuid}-vm"
            }
        },
            "sniffing": {
            "enabled": true,
            "destOverride": ["http", "tls", "quic"],
            "metadataOnly": false
            }
         }, 
EOF
else
cat >> "$HOME/cfasbx/sb.json" <<EOF
{
        "type": "vmess",
        "tag": "vmess-sb",
        "listen": "::",
        "listen_port": ${port_vm_ws},
        "users": [
            {
                "uuid": "${uuid}",
                "alterId": 0
            }
        ],
        "transport": {
            "type": "ws",
            "path": "${uuid}-vm",
            "max_early_data":2048,
            "early_data_header_name": "Sec-WebSocket-Protocol"
        }
    },
EOF
fi
else
vmp=vmptargo
fi
}

xrsbso(){
if [ -n "$sop" ]; then
sop=sopt
if [ -z "$port_so" ] && [ ! -e "$HOME/cfasbx/port_so" ]; then
port_so=$(shuf -i 10000-65535 -n 1)
echo "$port_so" > "$HOME/cfasbx/port_so"
elif [ -n "$port_so" ]; then
echo "$port_so" > "$HOME/cfasbx/port_so"
fi
port_so=$(cat "$HOME/cfasbx/port_so")
echo "Socks5端口：$port_so"
if [ -e "$HOME/cfasbx/xr.json" ]; then
cat >> "$HOME/cfasbx/xr.json" <<EOF
        {
         "tag": "socks5-xr",
         "port": ${port_so},
         "listen": "::",
         "protocol": "socks",
         "settings": {
            "auth": "password",
             "accounts": [
               {
               "user": "${uuid}",
               "pass": "${uuid}"
               }
            ],
            "udp": true
          },
            "sniffing": {
            "enabled": true,
            "destOverride": ["http", "tls", "quic"],
            "metadataOnly": false
            }
         }, 
EOF
else
cat >> "$HOME/cfasbx/sb.json" <<EOF
    {
      "tag": "socks5-sb",
      "type": "socks",
      "listen": "::",
      "listen_port": ${port_so},
      "users": [
      {
      "username": "${uuid}",
      "password": "${uuid}"
      }
     ]
    },
EOF
fi
else
sop=soptargo
fi
}

xrsbout(){
if [ -e "$HOME/cfasbx/xr.json" ]; then
sed -i '${s/,\s*$//}' "$HOME/cfasbx/xr.json"
cat >> "$HOME/cfasbx/xr.json" <<EOF
  ],
  "outbounds": [
    {
      "protocol": "freedom",
      "tag": "direct",
      "settings": {},
      "streamSettings": {
        "sockopt": {
          "domainStrategy": "${xryx}"
        }
      }
    },
    {
      "tag": "x-warp-out",
      "protocol": "wireguard",
      "settings": {
        "secretKey": "${pvk}",
        "address": [
          "172.16.0.2/32",
          "${wpv6}/128"
        ],
        "peers": [
          {
            "publicKey": "bmXOC+F1FxEMF9dyiK2H5/1SUtzH0JuVo51h2wPfgyo=",
            "allowedIPs": [
              "0.0.0.0/0",
              "::/0"
            ],
            "endpoint": "${xendip}:2408"
          }
        ],
        "reserved": ${res}
        }
    },
    {
      "tag":"warp-out",
      "protocol":"freedom",
      "settings":{},
      "streamSettings":{
        "sockopt":{
          "domainStrategy":"${wxryx}",
          "dialerProxy":"x-warp-out"
        }
      }
    }
  ],
  "routing": {
    "domainStrategy": "IPOnDemand",
    "rules": [
      {
        "type": "field",
        "ip": [ ${xip} ],
        "network": "tcp,udp",
        "outboundTag": "${x1outtag}"
      },
      {
        "type": "field",
        "network": "tcp,udp",
        "outboundTag": "${x2outtag}"
      }
    ]
  }
}
EOF
if pidof systemd >/dev/null 2>&1 && [ "$EUID" -eq 0 ]; then
cat > /etc/systemd/system/xr.service <<EOF
[Unit]
Description=xr service
After=network.target
[Service]
Type=simple
NoNewPrivileges=yes
TimeoutStartSec=0
ExecStart=/root/cfasbx/xray run -c /root/cfasbx/xr.json
Restart=on-failure
RestartSec=5s
StandardOutput=journal
StandardError=journal
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload >/dev/null 2>&1
systemctl enable xr >/dev/null 2>&1
systemctl start xr >/dev/null 2>&1
elif command -v rc-service >/dev/null 2>&1 && [ "$EUID" -eq 0 ]; then
cat > /etc/init.d/xray <<EOF
#!/sbin/openrc-run
description="xr service"
command="/root/cfasbx/xray"
command_args="run -c /root/cfasbx/xr.json"
command_background=yes
pidfile="/run/xray.pid"
command_background="yes"
depend() {
need net
}
EOF
chmod +x /etc/init.d/xray >/dev/null 2>&1
rc-update add xray default >/dev/null 2>&1
rc-service xray start >/dev/null 2>&1
else
nohup "$HOME/cfasbx/xray" run -c "$HOME/cfasbx/xr.json" >/dev/null 2>&1 &
fi
fi
if [ -e "$HOME/cfasbx/sb.json" ]; then
sed -i '${s/,\s*$//}' "$HOME/cfasbx/sb.json"
cat >> "$HOME/cfasbx/sb.json" <<EOF
  ],
  "outbounds": [
    {
      "type": "direct",
      "tag": "direct"
    }
  ],
  "endpoints": [
    {
      "type": "wireguard",
      "tag": "warp-out",
      "address": [
        "172.16.0.2/32",
        "${wpv6}/128"
      ],
      "private_key": "${pvk}",
      "peers": [
        {
          "address": "${sendip}",
          "port": 2408,
          "public_key": "bmXOC+F1FxEMF9dyiK2H5/1SUtzH0JuVo51h2wPfgyo=",
          "allowed_ips": [
            "0.0.0.0/0",
            "::/0"
          ],
          "reserved": $res
        }
      ]
    }
  ],
  "route": {
    "rules": [
       {
          "action": "sniff"
        },
       {
        "action": "resolve",
         "strategy": "${sbyx}"
       },
      {
        "ip_cidr": [ ${sip} ],         
        "outbound": "${s1outtag}"
      }
    ],
    "final": "${s2outtag}"
  }
}
EOF
if pidof systemd >/dev/null 2>&1 && [ "$EUID" -eq 0 ]; then
cat > /etc/systemd/system/sb.service <<EOF
[Unit]
Description=sb service
After=network.target
[Service]
Type=simple
NoNewPrivileges=yes
TimeoutStartSec=0
ExecStart=/root/cfasbx/sing-box run -c /root/cfasbx/sb.json
Restart=on-failure
RestartSec=5s
StandardOutput=journal
StandardError=journal
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload >/dev/null 2>&1
systemctl enable sb >/dev/null 2>&1
systemctl start sb >/dev/null 2>&1
elif command -v rc-service >/dev/null 2>&1 && [ "$EUID" -eq 0 ]; then
cat > /etc/init.d/sing-box <<EOF
#!/sbin/openrc-run
description="sb service"
command="/root/cfasbx/sing-box"
command_args="run -c /root/cfasbx/sb.json"
command_background=yes
pidfile="/run/sing-box.pid"
command_background="yes"
depend() {
need net
}
EOF
chmod +x /etc/init.d/sing-box >/dev/null 2>&1
rc-update add sing-box default >/dev/null 2>&1
rc-service sing-box start >/dev/null 2>&1
else
nohup "$HOME/cfasbx/sing-box" run -c "$HOME/cfasbx/sb.json" >/dev/null 2>&1 &
fi
fi
}
ins(){
if [ "$hyp" != yes ] && [ "$tup" != yes ] && [ "$anp" != yes ] && [ "$arp" != yes ] && [ "$ssp" != yes ]; then
installxray
xrsbvm
xrsbso
warpsx
xrsbout
hyp="hyptargo"; tup="tuptargo"; anp="anptargo"; arp="arptargo"; ssp="ssptargo"
elif [ "$xhp" != yes ] && [ "$vlp" != yes ] && [ "$vxp" != yes ] && [ "$vwp" != yes ]; then
installsb
xrsbvm
xrsbso
warpsx
xrsbout
xhp="xhptargo"; vlp="vlptargo"; vxp="vxptargo"; vwp="vwptargo"
else
installsb
installxray
xrsbvm
xrsbso
warpsx
xrsbout
fi
if [ -n "$argo" ] && [ -n "$vmag" ]; then
echo
echo "=========启用Cloudflared-argo内核========="
if [ ! -e "$HOME/cfasbx/cloudflared" ]; then
argocore=$({ command -v curl >/dev/null 2>&1 && curl -Ls https://data.jsdelivr.com/v1/package/gh/cloudflare/cloudflared || wget -qO- https://data.jsdelivr.com/v1/package/gh/cloudflare/cloudflared; } | grep -Eo '"[0-9.]+"' | sed -n 1p | tr -d '",')
echo "下载Cloudflared-argo最新正式版内核：$argocore"
url="https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-$cpu"; out="$HOME/cfasbx/cloudflared"; (command -v curl>/dev/null 2>&1 && curl -Lo "$out" -# --retry 2 "$url") || (command -v wget>/dev/null 2>&1 && timeout 3 wget -O "$out" --tries=2 "$url")
chmod +x "$HOME/cfasbx/cloudflared"
fi
if [ "$argo" = "vmpt+vxpt" ]; then argoport=$(cat "$HOME/cfasbx/port_vx" 2>/dev/null); argoport2=$(cat "$HOME/cfasbx/port_vm_ws" 2>/dev/null); echo "Vmessxh" > "$HOME/cfasbx/vlvm"; echo "$argoport2" > "$HOME/cfasbx/argoport2.log"; elif [ "$argo" = "vmpt" ]; then argoport=$(cat "$HOME/cfasbx/port_vm_ws" 2>/dev/null); echo "Vmess" > "$HOME/cfasbx/vlvm"; rm -f "$HOME/cfasbx/argoport2.log" "$HOME/cfasbx/sbargoym2.log"; elif [ "$argo" = "vwpt" ]; then argoport=$(cat "$HOME/cfasbx/port_vw" 2>/dev/null); echo "Vless" > "$HOME/cfasbx/vlvm"; rm -f "$HOME/cfasbx/argoport2.log" "$HOME/cfasbx/sbargoym2.log"; elif [ "$argo" = "vxpt" ]; then argoport=$(cat "$HOME/cfasbx/port_vx" 2>/dev/null); echo "Vlessxh" > "$HOME/cfasbx/vlvm"; rm -f "$HOME/cfasbx/argoport2.log" "$HOME/cfasbx/sbargoym2.log"; fi; echo "$argoport" > "$HOME/cfasbx/argoport.log"
if [ "$agqc" = "dual" ]; then argoproto=dual; elif [ "$agqc" = "quic" ]; then argoproto=quic; else argoproto=http2; fi; echo "$argoproto" > "$HOME/cfasbx/argoproto"
if [ "$argoproto" = "dual" ]; then argoproto_main=http2; else argoproto_main="$argoproto"; fi
if [ -n "${ARGO_DOMAIN}" ] && [ -n "${ARGO_AUTH}" ]; then
argoname='固定'
if pidof systemd >/dev/null 2>&1 && [ "$EUID" -eq 0 ]; then
cat > /etc/systemd/system/argo.service <<EOF
[Unit]
Description=argo service
After=network.target
[Service]
Type=simple
NoNewPrivileges=yes
TimeoutStartSec=0
ExecStart=/root/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol ${argoproto_main} run --token "${ARGO_AUTH}"
Restart=on-failure
RestartSec=5s
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload >/dev/null 2>&1
systemctl enable argo >/dev/null 2>&1
systemctl restart argo >/dev/null 2>&1
if [ "$argoproto" = "dual" ]; then
cat > /etc/systemd/system/argo-quic.service <<EOF
[Unit]
Description=argo quic service
After=network.target
[Service]
Type=simple
NoNewPrivileges=yes
TimeoutStartSec=0
ExecStart=/root/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol quic run --token "${ARGO_AUTH}"
Restart=on-failure
RestartSec=5s
[Install]
WantedBy=multi-user.target
EOF
systemctl daemon-reload >/dev/null 2>&1
systemctl enable argo-quic >/dev/null 2>&1
systemctl restart argo-quic >/dev/null 2>&1
fi
elif command -v rc-service >/dev/null 2>&1 && [ "$EUID" -eq 0 ]; then
cat > /etc/init.d/argo <<EOF
#!/sbin/openrc-run
description="argo service"
command="/root/cfasbx/cloudflared tunnel"
command_args="--no-autoupdate --edge-ip-version auto --protocol ${argoproto_main} run --token ${ARGO_AUTH}"
pidfile="/run/argo.pid"
command_background="yes"
depend() {
need net
}
EOF
chmod +x /etc/init.d/argo >/dev/null 2>&1
rc-update add argo default >/dev/null 2>&1
rc-service argo start >/dev/null 2>&1
if [ "$argoproto" = "dual" ]; then
cat > /etc/init.d/argo-quic <<EOF
#!/sbin/openrc-run
description="argo quic service"
command="/root/cfasbx/cloudflared tunnel"
command_args="--no-autoupdate --edge-ip-version auto --protocol quic run --token ${ARGO_AUTH}"
pidfile="/run/argo-quic.pid"
command_background="yes"
depend() {
need net
}
EOF
chmod +x /etc/init.d/argo-quic >/dev/null 2>&1
rc-update add argo-quic default >/dev/null 2>&1
rc-service argo-quic start >/dev/null 2>&1
fi
else
nohup "$HOME/cfasbx/cloudflared" tunnel --no-autoupdate --edge-ip-version auto --protocol http2 run --token "${ARGO_AUTH}" >/dev/null 2>&1 &
if [ "$argoproto" = "dual" ]; then
nohup "$HOME/cfasbx/cloudflared" tunnel --no-autoupdate --edge-ip-version auto --protocol quic run --token "${ARGO_AUTH}" >/dev/null 2>&1 &
fi
fi
echo "${ARGO_DOMAIN}" > "$HOME/cfasbx/sbargoym.log"
if [ "$argo" = "vmpt+vxpt" ]; then echo "${ARGO_DOMAIN2}" > "$HOME/cfasbx/sbargoym2.log"; else rm -f "$HOME/cfasbx/sbargoym2.log" "$HOME/cfasbx/argoport2.log"; fi
echo "${ARGO_AUTH}" > "$HOME/cfasbx/sbargotoken.log"
else
argoname='临时'
nohup "$HOME/cfasbx/cloudflared" tunnel --url http://localhost:$(cat $HOME/cfasbx/argoport.log) --edge-ip-version auto --no-autoupdate --protocol ${argoproto_main} > $HOME/cfasbx/argo.log 2>&1 &
fi
echo "申请Argo$argoname隧道中……请稍等"
sleep 15
if [ -n "${ARGO_DOMAIN}" ] && [ -n "${ARGO_AUTH}" ]; then
argodomain=$(cat "$HOME/cfasbx/sbargoym.log" 2>/dev/null)
else
argodomain=$(grep -a trycloudflare.com "$HOME/cfasbx/argo.log" 2>/dev/null | awk 'NR==2{print}' | awk -F// '{print $2}' | awk '{print $1}')
fi
if [ -n "${argodomain}" ]; then
echo "Argo$argoname隧道申请成功"
if [ "$argo" = "vmpt+vxpt" ]; then echo "双隧道：${ARGO_DOMAIN} -> localhost:${argoport} (VLESS-XHTTP)，${ARGO_DOMAIN2} -> localhost:${argoport2} (VMess-WS)，面板ingress请按此配置"; fi
else
echo "Argo$argoname隧道申请失败，请稍后再试"
fi
fi
sleep 5
echo
if find /proc/*/exe -type l 2>/dev/null | grep -E '/proc/[0-9]+/exe' | xargs -r readlink 2>/dev/null | grep -Eq 'cfasbx/(s|x)' || pgrep -f 'cfasbx/(s|x)' >/dev/null 2>&1 ; then
[ -f ~/.bashrc ] || touch ~/.bashrc
sed -i '/cfasbx/d' ~/.bashrc
SCRIPT_PATH="$HOME/bin/cfasbx"
mkdir -p "$HOME/bin"
(command -v curl >/dev/null 2>&1 && curl -sL "$cfasbxurl" -o "$SCRIPT_PATH") || (command -v wget >/dev/null 2>&1 && wget -qO "$SCRIPT_PATH" "$cfasbxurl")
chmod +x "$SCRIPT_PATH"
if ! pidof systemd >/dev/null 2>&1 && ! command -v rc-service >/dev/null 2>&1; then
echo "if ! find /proc/*/exe -type l 2>/dev/null | grep -E '/proc/[0-9]+/exe' | xargs -r readlink 2>/dev/null | grep -Eq 'cfasbx/(s|x)' && ! pgrep -f 'cfasbx/(s|x)' >/dev/null 2>&1; then echo '检测到系统可能中断过，或者变量格式错误？建议在SSH对话框输入 reboot 重启下服务器。现在自动执行Cfasbx脚本的节点恢复操作，请稍等……'; sleep 6; export cdnym=\"${cdnym}\" name=\"${name}\" ippz=\"${ippz}\" argo=\"${argo}\" uuid=\"${uuid}\" $wap=\"${warp}\" $xhp=\"${port_xh}\" $vxp=\"${port_vx}\" $ssp=\"${port_ss}\" $sop=\"${port_so}\" $anp=\"${port_an}\" $arp=\"${port_ar}\" $vlp=\"${port_vl_re}\" $vwp=\"${port_vw}\" $vmp=\"${port_vm_ws}\" $hyp=\"${port_hy2}\" $tup=\"${port_tu}\" reym=\"${ym_vl_re}\" agn=\"${ARGO_DOMAIN}\" agn2=\"${ARGO_DOMAIN2}\" agk=\"${ARGO_AUTH}\"; bash "$HOME/bin/cfasbx"; fi" >> ~/.bashrc
fi
sed -i '/export PATH="\$HOME\/bin:\$PATH"/d' ~/.bashrc
echo 'export PATH="$HOME/bin:$PATH"' >> "$HOME/.bashrc"
grep -qxF 'source ~/.bashrc' ~/.bash_profile 2>/dev/null || echo 'source ~/.bashrc' >> ~/.bash_profile
. ~/.bashrc 2>/dev/null
crontab -l > /tmp/crontab.tmp 2>/dev/null
if ! pidof systemd >/dev/null 2>&1 && ! command -v rc-service >/dev/null 2>&1; then
sed -i '/cfasbx\/sing-box/d' /tmp/crontab.tmp
sed -i '/cfasbx\/xray/d' /tmp/crontab.tmp
if find /proc/*/exe -type l 2>/dev/null | grep -E '/proc/[0-9]+/exe' | xargs -r readlink 2>/dev/null | grep -q 'cfasbx/s' || pgrep -f 'cfasbx/s' >/dev/null 2>&1 ; then
echo '@reboot sleep 10 && /bin/sh -c "nohup $HOME/cfasbx/sing-box run -c $HOME/cfasbx/sb.json >/dev/null 2>&1 &"' >> /tmp/crontab.tmp
fi
if find /proc/*/exe -type l 2>/dev/null | grep -E '/proc/[0-9]+/exe' | xargs -r readlink 2>/dev/null | grep -q 'cfasbx/x' || pgrep -f 'cfasbx/x' >/dev/null 2>&1 ; then
echo '@reboot sleep 10 && /bin/sh -c "nohup $HOME/cfasbx/xray run -c $HOME/cfasbx/xr.json >/dev/null 2>&1 &"' >> /tmp/crontab.tmp
fi
fi
sed -i '/cfasbx\/cloudflared/d' /tmp/crontab.tmp
if [ -n "$argo" ] && [ -n "$vmag" ]; then
if [ -n "${ARGO_DOMAIN}" ] && [ -n "${ARGO_AUTH}" ]; then
if ! pidof systemd >/dev/null 2>&1 && ! command -v rc-service >/dev/null 2>&1; then
if [ "$(cat $HOME/cfasbx/argoproto 2>/dev/null)" = "dual" ]; then
echo '@reboot sleep 10 && /bin/sh -c "nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol http2 run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 & nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol quic run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &"' >> /tmp/crontab.tmp
else
echo '@reboot sleep 10 && /bin/sh -c "nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol $(cat $HOME/cfasbx/argoproto 2>/dev/null | sed "s/^dual$/http2/" || echo http2) run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &"' >> /tmp/crontab.tmp
fi
fi
else
if command -v apk >/dev/null 2>&1; then
cat > /etc/local.d/alpinecfasbx.start <<EOF
#!/bin/bash
sleep 10
nohup $HOME/cfasbx/cloudflared tunnel --url http://localhost:\$(cat $HOME/cfasbx/argoport.log) --edge-ip-version auto --no-autoupdate --protocol ${argoproto_main} > $HOME/cfasbx/argo.log 2>&1 &
sleep 10
HOME="$HOME" $HOME/bin/cfasbx list >/dev/null 2>&1
EOF
chmod +x /etc/local.d/alpinecfasbx.start
rc-update add local default >/dev/null 2>&1
else
echo '@reboot sleep 10 && /bin/bash -c "nohup $HOME/cfasbx/cloudflared tunnel --url http://localhost:$(cat $HOME/cfasbx/argoport.log) --edge-ip-version auto --no-autoupdate --protocol $(cat $HOME/cfasbx/argoproto 2>/dev/null | sed "s/^dual$/http2/" || echo http2) > $HOME/cfasbx/argo.log 2>&1 & sleep 10 && bash $HOME/bin/cfasbx list >/dev/null 2>&1"' >> /tmp/crontab.tmp
fi
fi
fi
crontab /tmp/crontab.tmp >/dev/null 2>&1
rm /tmp/crontab.tmp
echo "Cfasbx脚本进程启动成功，安装完毕" && sleep 2
else
echo "Cfasbx脚本进程未启动，安装失败" && exit
fi
if [ -n "$cfip" ]; then
set -- $cfip
cdnip1="$1"
cdnip2="$2"
else
cdnip1="yx3.991376.xyz"
cdnip2="yx8.991376.xyz"
fi
}
cfasbxstatus(){
echo "=========当前三大内核运行状态========="
procs=$(find /proc/*/exe -type l 2>/dev/null | grep -E '/proc/[0-9]+/exe' | xargs -r readlink 2>/dev/null)
if echo "$procs" | grep -Eq 'cfasbx/s' || pgrep -f 'cfasbx/s' >/dev/null 2>&1; then
echo "Sing-box (版本V$("$HOME/cfasbx/sing-box" version 2>/dev/null | awk '/version/{print $NF}'))：运行中"
else
echo "Sing-box：未启用"
fi
if echo "$procs" | grep -Eq 'cfasbx/x' || pgrep -f 'cfasbx/x' >/dev/null 2>&1; then
echo "Xray (版本V$("$HOME/cfasbx/xray" version 2>/dev/null | awk '/^Xray/{print $2}'))：运行中"
else
echo "Xray：未启用"
fi
if echo "$procs" | grep -Eq 'cfasbx/c' || pgrep -f 'cfasbx/c' >/dev/null 2>&1; then
echo "Argo (版本V$("$HOME/cfasbx/cloudflared" version 2>/dev/null | awk '{print $3}'))：运行中"
else
echo "Argo：未启用"
fi
}
cip(){
if [ -z "$cdnip1" ] || [ -z "$cdnip2" ]; then
if [ -n "$cfip" ]; then
set -- $cfip
cdnip1="$1"
cdnip2="$2"
else
cdnip1="yx3.991376.xyz"
cdnip2="yx8.991376.xyz"
fi
fi
ipbest(){
serip=$( (command -v curl >/dev/null 2>&1 && (curl -s4m5 -k "$v46url" 2>/dev/null || curl -s6m5 -k "$v46url" 2>/dev/null) ) || (command -v wget >/dev/null 2>&1 && (timeout 3 wget -4 -qO- --tries=2 "$v46url" 2>/dev/null || timeout 3 wget -6 -qO- --tries=2 "$v46url" 2>/dev/null) ) )
if echo "$serip" | grep -q ':'; then
server_ip="[$serip]"
echo "$server_ip" > "$HOME/cfasbx/server_ip.log"
else
server_ip="$serip"
echo "$server_ip" > "$HOME/cfasbx/server_ip.log"
fi
}
ipchange(){
v4v6
if [ -z "$v4" ]; then
vps_ipv4='无IPV4'
vps_ipv6="$v6"
location="$v6dq"
elif [ -n "$v4" ] && [ -n "$v6" ]; then
vps_ipv4="$v4"
vps_ipv6="$v6"
location="$v4dq"
else
vps_ipv4="$v4"
vps_ipv6='无IPV6'
location="$v4dq"
fi
if echo "$v6" | grep -q '^2a09'; then
w6="【WARP】"
fi
if echo "$v4" | grep -q '^104.28'; then
w4="【WARP】"
fi
echo
cfasbxstatus
echo
echo "=========当前服务器本地IP情况========="
echo "本地IPV4地址：$vps_ipv4 $w4"
echo "本地IPV6地址：$vps_ipv6 $w6"
echo "服务器地区：$location"
echo
sleep 2
if [ "$ippz" = "4" ]; then
if [ -z "$v4" ]; then
ipbest
else
server_ip="$v4"
echo "$server_ip" > "$HOME/cfasbx/server_ip.log"
fi
elif [ "$ippz" = "6" ]; then
if [ -z "$v6" ]; then
ipbest
else
server_ip="[$v6]"
echo "$server_ip" > "$HOME/cfasbx/server_ip.log"
fi
else
ipbest
fi
}
ipchange
rm -rf "$HOME/cfasbx/jhsub.txt"
uuid=$(cat "$HOME/cfasbx/uuid")
server_ip=$(cat "$HOME/cfasbx/server_ip.log")
sxname=$(cat "$HOME/cfasbx/name" 2>/dev/null)
xvvmcdnym=$(cat "$HOME/cfasbx/cdnym" 2>/dev/null)
echo "*********************************************************"
echo "*********************************************************"
echo "Cfasbx脚本输出节点配置如下："
echo
case "$server_ip" in
104.28*|\[2a09*) echo "检测到有WARP的IP作为客户端地址 (104.28或者2a09开头的IP)，请把客户端地址上的WARP的IP手动更换为VPS本地IPV4或者IPV6地址" && sleep 3 ;;
esac
echo
ym_vl_re=$(cat "$HOME/cfasbx/ym_vl_re" 2>/dev/null)
cfip() { echo $((RANDOM % 13 + 1)); }
if [ -e "$HOME/cfasbx/xray" ]; then
private_key_x=$(cat "$HOME/cfasbx/xrk/private_key" 2>/dev/null)
public_key_x=$(cat "$HOME/cfasbx/xrk/public_key" 2>/dev/null)
short_id_x=$(cat "$HOME/cfasbx/xrk/short_id" 2>/dev/null)
enkey=$(cat "$HOME/cfasbx/xrk/enkey" 2>/dev/null)
fi
if [ -e "$HOME/cfasbx/sing-box" ]; then
private_key_s=$(cat "$HOME/cfasbx/sbk/private_key" 2>/dev/null)
public_key_s=$(cat "$HOME/cfasbx/sbk/public_key" 2>/dev/null)
short_id_s=$(cat "$HOME/cfasbx/sbk/short_id" 2>/dev/null)
sskey=$(cat "$HOME/cfasbx/sskey" 2>/dev/null)
fi
if grep xhttp-reality "$HOME/cfasbx/xr.json" >/dev/null 2>&1; then
echo "💣【 Vless-xhttp-reality-enc 】支持ENC加密，节点信息如下："
port_xh=$(cat "$HOME/cfasbx/port_xh")
vl_xh_link="vless://$uuid@$server_ip:$port_xh?encryption=$enkey&flow=xtls-rprx-vision&security=reality&sni=$ym_vl_re&fp=chrome&pbk=$public_key_x&sid=$short_id_x&type=xhttp&path=$uuid-xh&mode=auto#${sxname}vl-xhttp-reality-enc-$hostname"
echo "$vl_xh_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vl_xh_link"
echo
fi
if grep vless-xhttp "$HOME/cfasbx/xr.json" >/dev/null 2>&1; then
echo "💣【 Vless-xhttp-enc 】支持ENC加密，节点信息如下："
port_vx=$(cat "$HOME/cfasbx/port_vx")
vl_vx_link="vless://$uuid@$server_ip:$port_vx?encryption=$enkey&flow=xtls-rprx-vision&type=xhttp&path=$uuid-vx&mode=auto#${sxname}vl-xhttp-enc-$hostname"
echo "$vl_vx_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vl_vx_link"
echo
if [ -f "$HOME/cfasbx/cdnym" ]; then
echo "💣【 Vless-xhttp-ecn-cdn 】支持ENC加密，节点信息如下："
echo "注：默认地址 yg数字.ygkkk.dpdns.org 可自行更换优选IP域名，如是回源端口需手动修改443或者80系端口"
vl_vx_cdn_link="vless://$uuid@yg$(cfip).ygkkk.dpdns.org:$port_vx?encryption=$enkey&flow=xtls-rprx-vision&type=xhttp&host=$xvvmcdnym&path=$uuid-vx&mode=auto#${sxname}vl-xhttp-enc-cdn-$hostname"
echo "$vl_vx_cdn_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vl_vx_cdn_link"
echo
fi
fi
if grep vless-ws "$HOME/cfasbx/xr.json" >/dev/null 2>&1; then
echo "💣【 Vless-ws-enc 】支持ENC加密，节点信息如下："
port_vw=$(cat "$HOME/cfasbx/port_vw")
vl_vw_link="vless://$uuid@$server_ip:$port_vw?encryption=$enkey&flow=xtls-rprx-vision&type=ws&path=$uuid-vw#${sxname}vl-ws-enc-$hostname"
echo "$vl_vw_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vl_vw_link"
echo
if [ -f "$HOME/cfasbx/cdnym" ]; then
echo "💣【 Vless-ws-enc-cdn 】支持ENC加密，节点信息如下："
echo "注：默认地址 yg数字.ygkkk.dpdns.org 可自行更换优选IP域名，如是回源端口需手动修改443或者80系端口"
vl_vw_cdn_link="vless://$uuid@yg$(cfip).ygkkk.dpdns.org:$port_vw?encryption=$enkey&flow=xtls-rprx-vision&type=ws&host=$xvvmcdnym&path=$uuid-vw#${sxname}vl-ws-enc-cdn-$hostname"
echo "$vl_vw_cdn_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vl_vw_cdn_link"
echo
fi
fi
if grep reality-vision "$HOME/cfasbx/xr.json" >/dev/null 2>&1; then
echo "💣【 Vless-tcp-reality-vision 】节点信息如下："
port_vl_re=$(cat "$HOME/cfasbx/port_vl_re")
vl_link="vless://$uuid@$server_ip:$port_vl_re?encryption=none&flow=xtls-rprx-vision&security=reality&sni=$ym_vl_re&fp=chrome&pbk=$public_key_x&sid=$short_id_x&type=tcp&headerType=none#${sxname}vl-reality-vision-$hostname"
echo "$vl_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vl_link"
echo
sbvlpt(){
cat <<EOF
    {
      "type": "vless",
      "tag": "${sxname}vless-$hostname",
      "server": "$server_ip",
      "server_port": $port_vl_re,
      "uuid": "$uuid",
      "flow": "xtls-rprx-vision",
      "tls": {
        "enabled": true,
        "server_name": "$ym_vl_re",
        "utls": {
          "enabled": true,
          "fingerprint": "chrome"
        },
      "reality": {
          "enabled": true,
          "public_key": "$public_key_x",
          "short_id": "$short_id_x"
        }
      }
    },
EOF
}
sbvlpt1(){
echo "\"${sxname}vless-$hostname\","
}
clvlpt(){
cat <<EOF
- name: ${sxname}vless-reality-vision-$hostname               
  type: vless
  server: $server_ip                          
  port: $port_vl_re                                
  uuid: $uuid   
  network: tcp
  udp: true
  tls: true
  flow: xtls-rprx-vision
  servername: $ym_vl_re                 
  reality-opts: 
    public-key: $public_key_x    
    short-id: $short_id_x                      
  client-fingerprint: chrome
EOF
}
clvlpt1(){
echo "- ${sxname}vless-reality-vision-$hostname"
}
fi
if grep ss-2022 "$HOME/cfasbx/sb.json" >/dev/null 2>&1; then
echo "💣【 Shadowsocks-2022 】节点信息如下："
port_ss=$(cat "$HOME/cfasbx/port_ss")
ss_link="ss://$(echo -n "2022-blake3-aes-128-gcm:$sskey@$server_ip:$port_ss" | base64 -w0)#${sxname}Shadowsocks-2022-$hostname"
echo "$ss_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$ss_link"
echo
sbsspt(){
cat <<EOF
{
       "type": "shadowsocks",
       "tag": "${sxname}Shadowsocks-2022-$hostname",
       "server": "$server_ip",
       "server_port": $port_ss,
       "method": "2022-blake3-aes-128-gcm",
       "password": "$sskey",
       "udp_over_tcp": {
        "enabled": true,
        "version": 2
      }
     },
EOF
}
sbsspt1(){
echo "\"${sxname}Shadowsocks-2022-$hostname\","
}
clsspt(){
cat <<EOF
- name: "${sxname}Shadowsocks-2022-$hostname"
  type: ss
  server: $server_ip
  port: $port_ss
  cipher: 2022-blake3-aes-128-gcm
  password: "$sskey"
  udp: true
  udp-over-tcp: true
  udp-over-tcp-version: 2
EOF
}
clsspt1(){
echo "- ${sxname}Shadowsocks-2022-$hostname"
}
fi
if grep vmess-xr "$HOME/cfasbx/xr.json" >/dev/null 2>&1 || grep vmess-sb "$HOME/cfasbx/sb.json" >/dev/null 2>&1; then
echo "💣【 Vmess-ws 】节点信息如下："
port_vm_ws=$(cat "$HOME/cfasbx/port_vm_ws")
vm_link="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vm-ws-$hostname\", \"add\": \"$server_ip\", \"port\": \"$port_vm_ws\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"www.bing.com\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vm_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vm_link"
echo
sbvmpt(){
cat <<EOF
{
            "server": "$server_ip",
            "server_port": $port_vm_ws,
            "tag": "${sxname}vmess-$hostname",
            "tls": {
                "enabled": false,
                "server_name": "www.bing.com",
                "insecure": false,
                "utls": {
                    "enabled": true,
                    "fingerprint": "chrome"
                }
            },
            "packet_encoding": "packetaddr",
            "transport": {
                "headers": {
                    "Host": [
                        "www.bing.com"
                    ]
                },
                "path": "$uuid-vm",
                "type": "ws"
            },
            "type": "vmess",
            "security": "auto",
            "uuid": "$uuid"
        },
EOF
}
sbvmpt1(){
echo "\"${sxname}vmess-$hostname\","
}
clvmpt(){
cat <<EOF
- name: ${sxname}vmess-ws-$hostname                         
  type: vmess
  server: $server_ip                        
  port: $port_vm_ws                                     
  uuid: $uuid       
  alterId: 0
  cipher: auto
  udp: true
  tls: false
  network: ws
  servername: www.bing.com                    
  ws-opts:
    path: "$uuid-vm"                             
    headers:
      Host: www.bing.com
EOF
}
clvmpt1(){
echo "- ${sxname}vmess-ws-$hostname"
}
if [ -f "$HOME/cfasbx/cdnym" ]; then
echo "💣【 Vmess-ws-cdn 】节点信息如下："
echo "注：默认地址 yg数字.ygkkk.dpdns.org 可自行更换优选IP域名，如是回源端口需手动修改443或者80系端口"
vm_cdn_link="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vm-ws-cdn-$hostname\", \"add\": \"yg$(cfip).ygkkk.dpdns.org\", \"port\": \"$port_vm_ws\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$xvvmcdnym\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vm_cdn_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$vm_cdn_link"
echo
fi
fi
if grep anytls-sb "$HOME/cfasbx/sb.json" >/dev/null 2>&1; then
echo "💣【 AnyTLS 】节点信息如下："
port_an=$(cat "$HOME/cfasbx/port_an")
an_link="anytls://$uuid@$server_ip:$port_an?insecure=1&allowInsecure=1#${sxname}anytls-$hostname"
echo "$an_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$an_link"
echo
sbanpt(){
cat <<EOF
         {
            "type": "anytls",
            "tag": "${sxname}anytls-$hostname",
            "server": "$server_ip",
            "server_port": $port_an,
            "password": "$uuid",
            "idle_session_check_interval": "30s",
            "idle_session_timeout": "30s",
            "min_idle_session": 5,
            "tls": {
                "enabled": true,
                "insecure": true,
                "server_name": "www.bing.com"
            }
         },
EOF
}
sbanpt1(){
echo "\"${sxname}anytls-$hostname\","
}
clanpt(){
cat <<EOF
- name: ${sxname}anytls-$hostname
  type: anytls
  server: $server_ip
  port: $port_an
  password: $uuid
  client-fingerprint: chrome
  udp: true
  idle-session-check-interval: 30
  idle-session-timeout: 30
  sni: www.bing.com
  skip-cert-verify: true
EOF
}
clanpt1(){
echo "- ${sxname}anytls-$hostname"
}
fi
if grep anyreality-sb "$HOME/cfasbx/sb.json" >/dev/null 2>&1; then
echo "💣【 Any-Reality 】节点信息如下："
port_ar=$(cat "$HOME/cfasbx/port_ar")
ar_link="anytls://$uuid@$server_ip:$port_ar?security=reality&sni=$ym_vl_re&fp=chrome&pbk=$public_key_s&sid=$short_id_s&type=tcp&headerType=none#${sxname}any-reality-$hostname"
echo "$ar_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$ar_link"
echo
sbarpt(){
cat <<EOF
    {
        "type": "anytls",
        "tag": "${sxname}any-reality-$hostname",
        "server": "$server_ip",
        "server_port": $port_ar,
        "password": "$uuid",
        "idle_session_check_interval": "30s",
        "idle_session_timeout": "30s",
        "min_idle_session": 5,
        "tls": {
        "enabled": true,
        "server_name": "$ym_vl_re",
        "utls": {
          "enabled": true,
          "fingerprint": "chrome"
        },
      "reality": {
          "enabled": true,
          "public_key": "$public_key_s",
          "short_id": "$short_id_s"
        }
      }
         },
EOF
}
sbarpt1(){
echo "\"${sxname}any-reality-$hostname\","
}
fi
if grep hy2-sb "$HOME/cfasbx/sb.json" >/dev/null 2>&1; then
echo "💣【 Hysteria2 】节点信息如下："
port_hy2=$(cat "$HOME/cfasbx/port_hy2")
hy2_ports=$(iptables -t nat -nL --line 2>/dev/null | grep -w "$port_hy2" | awk '{print $8}' | sed 's/dpts://; s/dpt://' | tr '\n' ',' | sed 's/,$//')
if [ -n "$hy2_ports" ] && [ -n "$hyjpt" ]; then
echo "Hysteria2跳跃端口已开启：$hy2_ports"
cmhy2pt=$(echo $hy2_ports | tr ':' '-')
hyps="&mport=$cmhy2pt"
sbhy2pt=$(echo "$hy2_ports" | grep -o '[0-9]\+:[0-9]\+' | sed 's/.*/"&"/' | paste -sd,)
sbhy2ports(){
    cat <<EOF
  "server_ports": [ $sbhy2pt ],
EOF
}
else
hyps=
fi
if [ -s "$HOME/cfasbx/hyym" ]; then hysni=$(cat "$HOME/cfasbx/hyym"); hyins=0; hyinsb=false; else hysni=www.bing.com; hyins=1; hyinsb=true; fi
hy2_link="hysteria2://$uuid@$server_ip:$port_hy2?security=tls&alpn=h3&insecure=${hyins}&allowInsecure=${hyins}$hyps&sni=${hysni}#${sxname}hy2-$hostname"
echo "$hy2_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$hy2_link"
echo
sbhypt(){
cat <<EOF
    {
        "type": "hysteria2",
        "tag": "${sxname}hy2-$hostname",
        "server": "$server_ip",
        "server_port": $port_hy2,
$(sbhy2ports 2>/dev/null)
        "password": "$uuid",
        "tls": {
            "enabled": true,
            "server_name": "${hysni}",
            "insecure": ${hyinsb},
            "alpn": [
                "h3"
            ]
        }
    },
EOF
}
sbhypt1(){
echo "\"${sxname}hy2-$hostname\","
}
clhypt(){
cat <<EOF
- name: ${sxname}hysteria2-$hostname                            
  type: hysteria2                                      
  server: $server_ip                              
  port: $port_hy2
  ports: $cmhy2pt
  password: $uuid                          
  alpn:
    - h3
  sni: ${hysni}                               
  skip-cert-verify: ${hyinsb}
  fast-open: true
EOF
}
clhypt1(){
echo "- ${sxname}hysteria2-$hostname"
}
fi
if grep tuic5-sb "$HOME/cfasbx/sb.json" >/dev/null 2>&1; then
echo "💣【 Tuic 】节点信息如下："
port_tu=$(cat "$HOME/cfasbx/port_tu")
tuic5_link="tuic://$uuid:$uuid@$server_ip:$port_tu?congestion_control=bbr&udp_relay_mode=native&alpn=h3&sni=www.bing.com&insecure=1&allowInsecure=1&allow_insecure=1#${sxname}tuic-$hostname"
echo "$tuic5_link" >> "$HOME/cfasbx/jhsub.txt"
echo "$tuic5_link"
echo
sbtupt(){
cat <<EOF
        {
            "type":"tuic",
            "tag": "${sxname}tuic5-$hostname",
            "server": "$server_ip",
            "server_port": $port_tu,
            "uuid": "$uuid",
            "password": "$uuid",
            "congestion_control": "bbr",
            "udp_relay_mode": "native",
            "udp_over_stream": false,
            "zero_rtt_handshake": false,
            "heartbeat": "10s",
            "tls":{
                "enabled": true,
                "server_name": "www.bing.com",
                "insecure": true,
                "alpn": [
                    "h3"
                ]
            }
        },
EOF
}
sbtupt1(){
echo "\"${sxname}tuic5-$hostname\","
}
cltupt(){
cat <<EOF
- name: ${sxname}tuic5-$hostname                            
  server: $server_ip                      
  port: $port_tu                                    
  type: tuic
  uuid: $uuid       
  password: $uuid   
  alpn: [h3]
  disable-sni: true
  reduce-rtt: true
  udp-relay-mode: native
  congestion-controller: bbr
  sni: www.bing.com                                
  skip-cert-verify: true
EOF
}
cltupt1(){
echo "- ${sxname}tuic5-$hostname"
}
fi
if grep socks5-xr "$HOME/cfasbx/xr.json" >/dev/null 2>&1 || grep socks5-sb "$HOME/cfasbx/sb.json" >/dev/null 2>&1; then
echo "💣【 Socks5 】客户端信息如下："
port_so=$(cat "$HOME/cfasbx/port_so")
echo "请配合其他应用内置代理使用，勿做节点直接使用"
echo "客户端地址：$server_ip"
echo "客户端端口：$port_so"
echo "客户端用户名：$uuid"
echo "客户端密码：$uuid"
echo
fi
argodomain=$(cat "$HOME/cfasbx/sbargoym.log" 2>/dev/null)
[ -z "$argodomain" ] && argodomain=$(grep -a trycloudflare.com "$HOME/cfasbx/argo.log" 2>/dev/null | awk 'NR==2{print}' | awk -F// '{print $2}' | awk '{print $1}')
argodomain2=$(cat "$HOME/cfasbx/sbargoym2.log" 2>/dev/null)
if [ -n "$argodomain" ]; then
vlvm=$(cat $HOME/cfasbx/vlvm 2>/dev/null)
vmargodomain="$argodomain"
[ "$vlvm" = "Vmessxh" ] && [ -n "$argodomain2" ] && vmargodomain="$argodomain2"
if [ "$vlvm" = "Vmess" ] || [ "$vlvm" = "Vmessxh" ]; then
vmatls_link1="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-tls-argo-$hostname-443\", \"add\": \"$cdnip1\", \"port\": \"443\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"tls\", \"sni\": \"$vmargodomain\", \"alpn\": \"\", \"fp\": \"chrome\"}" | base64 -w0)"
echo "$vmatls_link1" >> "$HOME/cfasbx/jhsub.txt"
vmatls_link2="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-tls-argo-$hostname-8443\", \"add\": \"yg2.ygkkk.dpdns.org\", \"port\": \"8443\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"tls\", \"sni\": \"$vmargodomain\", \"alpn\": \"\", \"fp\": \"chrome\"}" | base64 -w0)"
echo "$vmatls_link2" >> "$HOME/cfasbx/jhsub.txt"
vmatls_link3="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-tls-argo-$hostname-2053\", \"add\": \"yg3.ygkkk.dpdns.org\", \"port\": \"2053\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"tls\", \"sni\": \"$vmargodomain\", \"alpn\": \"\", \"fp\": \"chrome\"}" | base64 -w0)"
echo "$vmatls_link3" >> "$HOME/cfasbx/jhsub.txt"
vmatls_link4="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-tls-argo-$hostname-2083\", \"add\": \"yg4.ygkkk.dpdns.org\", \"port\": \"2083\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"tls\", \"sni\": \"$vmargodomain\", \"alpn\": \"\", \"fp\": \"chrome\"}" | base64 -w0)"
echo "$vmatls_link4" >> "$HOME/cfasbx/jhsub.txt"
vmatls_link5="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-tls-argo-$hostname-2087\", \"add\": \"yg5.ygkkk.dpdns.org\", \"port\": \"2087\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"tls\", \"sni\": \"$vmargodomain\", \"alpn\": \"\", \"fp\": \"chrome\"}" | base64 -w0)"
echo "$vmatls_link5" >> "$HOME/cfasbx/jhsub.txt"
vmatls_link6="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-tls-argo-$hostname-2096\", \"add\": \"[2606:4700::0]\", \"port\": \"2096\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"tls\", \"sni\": \"$vmargodomain\", \"alpn\": \"\", \"fp\": \"chrome\"}" | base64 -w0)"
echo "$vmatls_link6" >> "$HOME/cfasbx/jhsub.txt"
vma_link7="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-argo-$hostname-80\", \"add\": \"$cdnip2\", \"port\": \"80\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vma_link7" >> "$HOME/cfasbx/jhsub.txt"
vma_link8="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-argo-$hostname-8080\", \"add\": \"yg7.ygkkk.dpdns.org\", \"port\": \"8080\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vma_link8" >> "$HOME/cfasbx/jhsub.txt"
vma_link9="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-argo-$hostname-8880\", \"add\": \"yg8.ygkkk.dpdns.org\", \"port\": \"8880\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vma_link9" >> "$HOME/cfasbx/jhsub.txt"
vma_link10="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-argo-$hostname-2052\", \"add\": \"yg9.ygkkk.dpdns.org\", \"port\": \"2052\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vma_link10" >> "$HOME/cfasbx/jhsub.txt"
vma_link11="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-argo-$hostname-2082\", \"add\": \"yg10.ygkkk.dpdns.org\", \"port\": \"2082\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vma_link11" >> "$HOME/cfasbx/jhsub.txt"
vma_link12="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-argo-$hostname-2086\", \"add\": \"yg11.ygkkk.dpdns.org\", \"port\": \"2086\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vma_link12" >> "$HOME/cfasbx/jhsub.txt"
vma_link13="vmess://$(echo "{ \"v\": \"2\", \"ps\": \"${sxname}vmess-ws-argo-$hostname-2095\", \"add\": \"[2400:cb00:2049::0]\", \"port\": \"2095\", \"id\": \"$uuid\", \"aid\": \"0\", \"scy\": \"auto\", \"net\": \"ws\", \"type\": \"none\", \"host\": \"$vmargodomain\", \"path\": \"/$uuid-vm\", \"tls\": \"\"}" | base64 -w0)"
echo "$vma_link13" >> "$HOME/cfasbx/jhsub.txt"
sbvmargopt(){
cat <<EOF
{
            "server": "$cdnip1",
            "server_port": 443,
            "tag": "${sxname}vmess-ws-tls-argo-$hostname-443",
            "tls": {
                "enabled": true,
                "server_name": "$vmargodomain",
                "insecure": false,
                "utls": {
                    "enabled": true,
                    "fingerprint": "chrome"
                }
            },
            "packet_encoding": "packetaddr",
            "transport": {
                "headers": {
                    "Host": [
                        "$vmargodomain"
                    ]
                },
                "path": "$uuid-vm",
                "type": "ws"
            },
            "type": "vmess",
            "security": "auto",
            "uuid": "$uuid"
        },
{
            "server": "$cdnip2",
            "server_port": 80,
            "tag": "${sxname}vmess-ws-argo-$hostname-80",
            "tls": {
                "enabled": false,
                "server_name": "$vmargodomain",
                "insecure": false,
                "utls": {
                    "enabled": true,
                    "fingerprint": "chrome"
                }
            },
            "packet_encoding": "packetaddr",
            "transport": {
                "headers": {
                    "Host": [
                        "$vmargodomain"
                    ]
                },
                "path": "$uuid-vm",
                "type": "ws"
            },
            "type": "vmess",
            "security": "auto",
            "uuid": "$uuid"
        },
EOF
}
sbvmargopt1(){
echo "\"${sxname}vmess-ws-tls-argo-$hostname-443\","
echo "\"${sxname}vmess-ws-argo-$hostname-80\","
}
clvmargopt(){
cat <<EOF
- name: ${sxname}vmess-ws-tls-argo-$hostname-443                         
  type: vmess
  server: "$cdnip1"                       
  port: 443                                     
  uuid: $uuid       
  alterId: 0
  cipher: auto
  udp: true
  tls: true
  network: ws
  servername: $vmargodomain                    
  ws-opts:
    path: "$uuid-vm"                             
    headers:
      Host: $vmargodomain
- name: ${sxname}vmess-ws-argo-$hostname-80                         
  type: vmess
  server: "$cdnip2"                        
  port: 80                                     
  uuid: $uuid       
  alterId: 0
  cipher: auto
  udp: true
  tls: false
  network: ws
  servername: $vmargodomain                    
  ws-opts:
    path: "$uuid-vm"                             
    headers:
      Host: $vmargodomain
EOF
}
clvmargopt1(){
echo "- ${sxname}vmess-ws-tls-argo-$hostname-443"
echo "- ${sxname}vmess-ws-argo-$hostname-80"
}
fi
if [ "$vlvm" = "Vless" ]; then
vwatls_link1="vless://$uuid@$cdnip1:443?encryption=$enkey&flow=xtls-rprx-vision&type=ws&host=$argodomain&path=$uuid-vw&security=tls&sni=$argodomain&fp=chrome&insecure=0&allowInsecure=0#${sxname}vless-ws-tls-argo-enc-vision-$hostname"
echo "$vwatls_link1" >> "$HOME/cfasbx/jhsub.txt"
vwa_link2="vless://$uuid@$cdnip2:80?encryption=$enkey&flow=xtls-rprx-vision&type=ws&host=$argodomain&path=$uuid-vw&security=none#${sxname}vless-ws-argo-enc-vision-$hostname"
echo "$vwa_link2" >> "$HOME/cfasbx/jhsub.txt"
elif [ "$vlvm" = "Vlessxh" ] || [ "$vlvm" = "Vmessxh" ]; then
vwatls_link1="vless://$uuid@$cdnip1:443?encryption=$enkey&flow=xtls-rprx-vision&type=xhttp&host=$argodomain&path=$uuid-vx&mode=packet-up&security=tls&sni=$argodomain&fp=chrome&insecure=0&allowInsecure=0#${sxname}vless-xhttp-tls-argo-enc-vision-$hostname"
echo "$vwatls_link1" >> "$HOME/cfasbx/jhsub.txt"
vwa_link2="vless://$uuid@$cdnip2:80?encryption=$enkey&flow=xtls-rprx-vision&type=xhttp&host=$argodomain&path=$uuid-vx&mode=packet-up&security=none#${sxname}vless-xhttp-argo-enc-vision-$hostname"
echo "$vwa_link2" >> "$HOME/cfasbx/jhsub.txt"
fi
sbtk=$(cat "$HOME/cfasbx/sbargotoken.log" 2>/dev/null)
if [ -n "$sbtk" ]; then
nametn="Argo固定隧道token：$sbtk"
fi
if [ "$vlvm" = "Vmessxh" ]; then
argoshow=$(
echo "Argo双隧道：VLESS-XHTTP端口 $(cat $HOME/cfasbx/argoport.log 2>/dev/null)，VMess-WS端口 $(cat $HOME/cfasbx/argoport2.log 2>/dev/null)
Argo域名：$argodomain (XHTTP) / $vmargodomain (VMess)
$nametn

1、💣443端口的双隧道节点(优选IP与443系端口随便换)
XHTTP：$vwatls_link1
VMess：$vmatls_link1

2、💣80端口的双隧道节点(优选IP与80系端口随便换)
XHTTP：$vwa_link2
VMess：$vma_link7
"
)
else
argoshow=$(
echo "Argo隧道端口正在使用$vlvm-ws主协议端口：$(cat $HOME/cfasbx/argoport.log 2>/dev/null)
Argo域名：$argodomain
$nametn

1、💣443端口的$vlvm-ws-tls-argo节点(优选IP与443系端口随便换)
${vmatls_link1}${vwatls_link1}

2、💣80端口的$vlvm-ws-argo节点(优选IP与80系端口随便换)
${vma_link7}${vwa_link2}
"
)
fi
fi

get_func() {
local f=$1
if type "$f" >/dev/null 2>&1; then
local out
out=$($f)
[ -n "$out" ] && printf "%s\n" "$out"
fi
}
sbxy="$(get_func sbvlpt; get_func sbsspt; get_func sbanpt; get_func sbarpt; get_func sbvmpt; get_func sbhypt; get_func sbtupt; get_func sbvmargopt)"
clxy="$(get_func clvlpt; get_func clsspt; get_func clanpt; get_func clvmpt; get_func clhypt; get_func cltupt; get_func clvmargopt)"
sbgz="$(get_func sbvlpt1; get_func sbsspt1; get_func sbanpt1; get_func sbarpt1; get_func sbvmpt1; get_func sbhypt1; get_func sbtupt1; get_func sbvmargopt1)"
clgz="$({ get_func clvlpt1; get_func clsspt1; get_func clanpt1; get_func clvmpt1; get_func clhypt1; get_func cltupt1; get_func clvmargopt1; } | sed '2,$s/^/    /')"
sbgz=$(printf "%s\n" "$sbgz" | sed '$ s/,$//')
cat > $HOME/cfasbx/sbox.json <<EOF
{
    "log": {
        "disabled": false,
        "level": "info",
        "timestamp": true
    },
    "experimental": {
        "cache_file": {
            "enabled": true,
            "path": "./cache.db",
            "store_fakeip": true
        },
        "clash_api": {
            "external_controller": "127.0.0.1:9090",
            "external_ui": "ui",
            "default_mode": "Rule"
        }
    },
    "dns": {
        "servers": [
            {
                "tag": "aliDns",
                "type": "https",
                "server": "dns.alidns.com",
                "path": "/dns-query",
                "domain_resolver": "local"
            },
            {
                "tag": "local",
                "type": "udp",
                "server": "223.5.5.5"
            },
            {
                "tag": "proxyDns",
                "type": "https",
                "server": "dns.google",
                "path": "/dns-query",
	              "domain_resolver": "aliDns",
                "detour": "proxy"
            },
           {
        "type": "fakeip",
        "tag": "fakeip",
        "inet4_range": "198.18.0.0/15",
        "inet6_range": "fc00::/18"
      }
        ],
        "rules": [
            {
                "rule_set": "geosite-cn",
                "clash_mode": "Rule",
                "server": "aliDns"
            },
            {
                "clash_mode": "Direct",
                "server": "local"
            },
            {
                "clash_mode": "Global",
                "server": "proxyDns"
            },
            {
        "query_type": [
          "A",
          "AAAA"
        ],
        "server": "fakeip"
      }
        ],
        "final": "proxyDns",
        "strategy": "prefer_ipv4"
    },
    "inbounds": [
        {
            "type": "tun",
            "tag": "tun-in",
            "address": [
                "172.19.0.1/30",
                "fd00::1/126"
            ],
            "auto_route": true,
            "strict_route": true
        }
    ],
    "route": {
        "rules": [
            {
	 "inbound": "tun-in",
                "action": "sniff"
            },
            {
                "type": "logical",
                "mode": "or",
                "rules": [
                    {
                        "port": 53
                    },
                    {
                        "protocol": "dns"
                    }
                ],
                "action": "hijack-dns"
            },
         {
          "clash_mode": "Global",
          "outbound": "proxy"
         },
        {
        "rule_set": "geosite-cn",
        "clash_mode": "Rule",
        "outbound": "direct"
       },
     {
    "rule_set": "geoip-cn",
    "clash_mode": "Rule",
    "outbound": "direct"
      },
     {
    "ip_is_private": true,
    "clash_mode": "Rule",
    "outbound": "direct"
    },
     {
      "clash_mode": "Direct",
      "outbound": "direct"
     }		
        ],
        "rule_set": [
            {
                "tag": "geosite-cn",
                "type": "remote",
                "format": "binary",
                "url": "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@sing/geo/geosite/geolocation-cn.srs",
                "download_detour": "direct"
            },
            {
                "tag": "geoip-cn",
                "type": "remote",
                "format": "binary",
                "url": "https://cdn.jsdelivr.net/gh/MetaCubeX/meta-rules-dat@sing/geo/geoip/cn.srs",
                "download_detour": "direct"
            }
        ],
        "final": "proxy",
        "auto_detect_interface": true,
        "default_domain_resolver": {
        "server": "aliDns"
        }
    },
  "outbounds": [
   $sbxy
        {
            "tag": "proxy",
            "type": "selector",
            "default": "auto",
            "outbounds": [
        "auto",
        $sbgz
            ]
        },
        {
            "tag": "auto",
            "type": "urltest",
            "outbounds": [
            $sbgz
            ],
            "url": "http://www.gstatic.com/generate_204",
            "interval": "10m",
            "tolerance": 50
        },
        {
            "type": "direct",
            "tag": "direct"
        }
    ]
}
EOF

cat > $HOME/cfasbx/clmi.yaml <<EOF
port: 7890
allow-lan: true
mode: rule
log-level: info
unified-delay: true
dns:
  enable: true 
  listen: "0.0.0.0:1053"
  ipv6: true
  prefer-h3: false
  respect-rules: true
  use-system-hosts: false
  cache-algorithm: "arc"
  enhanced-mode: "fake-ip"
  fake-ip-range: "198.18.0.1/16"
  fake-ip-filter:
    - "+.lan"
    - "+.local"
    - "+.msftconnecttest.com"
    - "+.msftncsi.com"
    - "localhost.ptlogin2.qq.com"
    - "localhost.sec.qq.com"
    - "+.in-addr.arpa"
    - "+.ip6.arpa"
    - "time.*.com"
    - "time.*.gov"
    - "pool.ntp.org"
    - "localhost.work.weixin.qq.com"
  default-nameserver: ["223.5.5.5", "119.29.29.29"]
  nameserver:
    - "https://1.1.1.1/dns-query"
    - "https://8.8.8.8/dns-query"
  proxy-server-nameserver:
    - "https://223.5.5.5/dns-query"
    - "https://doh.pub/dns-query"
nameserver-policy:
  "geosite:cn":
     - "https://223.5.5.5/dns-query"
     - "https://doh.pub/dns-query"
proxies:
$clxy

proxy-groups:
- name: 负载均衡
  type: load-balance
  url: https://www.gstatic.com/generate_204
  interval: 300
  strategy: round-robin
  proxies:
    $clgz
- name: 自动选择
  type: url-test
  url: https://www.gstatic.com/generate_204
  interval: 300
  tolerance: 50
  proxies:
    $clgz 
- name: 🌍选择代理节点
  type: select
  proxies:
    - 负载均衡                                         
    - 自动选择
    - DIRECT
    $clgz
rules:
  - GEOIP,LAN,DIRECT
  - GEOIP,CN,DIRECT
  - MATCH,🌍选择代理节点
EOF
echo "---------------------------------------------------------"
echo "$argoshow"
echo
if [ -s $HOME/cfasbx/subport.log ]; then
showsubport=$(cat $HOME/cfasbx/subport.log)
if ps -ef 2>/dev/null | grep "$showsubport" | grep -v grep >/dev/null; then
showsubtoken=$(cat $HOME/cfasbx/subtoken.log 2>/dev/null)
subip=$(cat $HOME/cfasbx/server_ip.log 2>/dev/null)
suburl="$subip:$showsubport/$showsubtoken"
echo "**********************************************************"
echo "Clash/Mihomo本地IP订阅地址：http://$suburl/clmi.yaml"
echo "Sing-box本地IP订阅地址：http://$suburl/sbox.json"
echo "聚合协议本地IP订阅地址：http://$suburl/jhsub.txt"
echo "**********************************************************"
fi
fi
echo
echo "---------------------------------------------------------"
echo "聚合节点信息，请进入 $HOME/cfasbx/jhsub.txt 文件目录查看或者运行 cat $HOME/cfasbx/jhsub.txt 查看"
echo "========================================================="
showstartcmd
echo
echo "相关快捷方式如下：(首次安装成功后需重连SSH，cfasbx快捷方式才可生效；如未生效，请使用主脚本)"
showmode
}
cleandel(){
for P in /proc/[0-9]*; do if [ -L "$P/exe" ]; then TARGET=$(readlink -f "$P/exe" 2>/dev/null); if echo "$TARGET" | grep -qE '/cfasbx/c|/cfasbx/s|/cfasbx/x'; then PID=$(basename "$P"); kill "$PID" 2>/dev/null; fi; fi; done
kill -15 $(pgrep -f 'cfasbx/s' 2>/dev/null) $(pgrep -f 'cfasbx/c' 2>/dev/null) $(pgrep -f 'cfasbx/x' 2>/dev/null) $(pgrep -f 'websbx' 2>/dev/null) >/dev/null 2>&1
sed -i '/cfasbx/d' ~/.bashrc
sed -i '/export PATH="\$HOME\/bin:\$PATH"/d' ~/.bashrc
. ~/.bashrc 2>/dev/null
crontab -l > /tmp/crontab.tmp 2>/dev/null
sed -i '/cfasbx\/sing-box/d' /tmp/crontab.tmp
sed -i '/cfasbx\/xray/d' /tmp/crontab.tmp
sed -i '/cfasbx\/cloudflared/d' /tmp/crontab.tmp
sed -i '/websbx/d' /tmp/crontab.tmp
crontab /tmp/crontab.tmp >/dev/null 2>&1
rm /tmp/crontab.tmp
rm -rf  "$HOME/bin/cfasbx"
if pidof systemd >/dev/null 2>&1; then
for svc in xr sb argo argo-quic; do
systemctl stop "$svc" >/dev/null 2>&1
systemctl disable "$svc" >/dev/null 2>&1
done
rm -rf /etc/systemd/system/{xr.service,sb.service,argo.service,argo-quic.service}
elif command -v rc-service >/dev/null 2>&1; then
for svc in sing-box xray argo argo-quic; do
rc-service "$svc" stop >/dev/null 2>&1
rc-update del "$svc" default >/dev/null 2>&1
done
rm -rf /etc/init.d/{sing-box,xray,argo,argo-quic} /etc/local.d/alpinecfasbx.start /etc/local.d/alpinesubsbx.start
iptables -t nat -F PREROUTING >/dev/null 2>&1
netfilter-persistent save >/dev/null 2>&1
rc-service iptables save >/dev/null 2>&1
rc-service ip6tables save >/dev/null 2>&1
fi
}
xrestart(){
kill -15 $(pgrep -f 'cfasbx/x' 2>/dev/null) >/dev/null 2>&1
if pidof systemd >/dev/null 2>&1; then
systemctl restart xr >/dev/null 2>&1
elif command -v rc-service >/dev/null 2>&1; then
rc-service xray restart >/dev/null 2>&1
else
nohup $HOME/cfasbx/xray run -c $HOME/cfasbx/xr.json >/dev/null 2>&1 &
fi
}
sbrestart(){
kill -15 $(pgrep -f 'cfasbx/s' 2>/dev/null) >/dev/null 2>&1
if pidof systemd >/dev/null 2>&1; then
systemctl restart sb >/dev/null 2>&1
elif command -v rc-service >/dev/null 2>&1; then
rc-service sing-box restart >/dev/null 2>&1
else
nohup $HOME/cfasbx/sing-box run -c $HOME/cfasbx/sb.json >/dev/null 2>&1 &
fi
}
uparg(){
argo_target="$1"
if [ ! -x "$HOME/cfasbx/cloudflared" ]; then
echo "未找到 $HOME/cfasbx/cloudflared，未启用Argo，无需更新"
return 1
fi
argo_cur=$("$HOME/cfasbx/cloudflared" version 2>/dev/null | awk '{print $3}')
if [ -n "$argo_target" ]; then
argo_new=$(echo "$argo_target" | sed 's/^v//')
else
argo_new=$(command -v curl >/dev/null 2>&1 && curl -sIL -m 15 -o /dev/null -w '%{url_effective}' https://github.com/cloudflare/cloudflared/releases/latest 2>/dev/null | sed -n 's#.*/tag/v*\([0-9][0-9.]*\)$#\1#p')
[ -n "$argo_new" ] || argo_new=$({ command -v curl >/dev/null 2>&1 && curl -sm15 https://api.github.com/repos/cloudflare/cloudflared/releases/latest || timeout 15 wget -qO- https://api.github.com/repos/cloudflare/cloudflared/releases/latest; } | grep -m1 '"tag_name"' | sed 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v*\([^"]*\)".*/\1/')
fi
if [ -z "$argo_new" ]; then
echo "警告：无法获取Cloudflared官方最新版本号，跳过更新，继续使用当前版本"
return 1
fi
if [ "$argo_cur" = "$argo_new" ]; then
echo "Cloudflared-argo已是最新版本：$argo_cur，无需更新"
return 1
fi
echo "Cloudflared-argo：${argo_cur:-未知} -> $argo_new"
argo_tmp="$HOME/cfasbx/cloudflared.new"
argo_url="https://github.com/cloudflare/cloudflared/releases/download/$argo_new/cloudflared-linux-$cpu"
rm -f "$argo_tmp"
(command -v curl >/dev/null 2>&1 && curl -Lo "$argo_tmp" -# --retry 2 "$argo_url") || (command -v wget >/dev/null 2>&1 && wget -O "$argo_tmp" --tries=2 "$argo_url")
chmod +x "$argo_tmp" 2>/dev/null
if ! "$argo_tmp" version >/dev/null 2>&1; then
echo "下载失败或新文件无法运行，已放弃更新，当前Argo未改动"
rm -f "$argo_tmp"
return 1
fi
cp -f "$HOME/cfasbx/cloudflared" "$HOME/cfasbx/cloudflared.bak" 2>/dev/null
mv -f "$argo_tmp" "$HOME/cfasbx/cloudflared"
if [ ! -e "$HOME/cfasbx/sbargotoken.log" ]; then
echo "提示：当前是临时隧道，重启后trycloudflare域名会变化（固定隧道不受影响）"
fi
return 0
}
argorestart(){
if [ -e "$HOME/cfasbx/sbargotoken.log" ]; then
if pidof systemd >/dev/null 2>&1; then
systemctl restart argo >/dev/null 2>&1
[ -e /etc/systemd/system/argo-quic.service ] && systemctl restart argo-quic >/dev/null 2>&1
return 0
elif command -v rc-service >/dev/null 2>&1; then
rc-service argo restart >/dev/null 2>&1
[ -e /etc/init.d/argo-quic ] && rc-service argo-quic restart >/dev/null 2>&1
return 0
fi
fi
for P in /proc/[0-9]*; do [ -L "$P/exe" ] || continue; TARGET=$(readlink -f "$P/exe" 2>/dev/null) || continue; case "$TARGET" in *"/cfasbx/c"*) kill "$(basename "$P")" 2>/dev/null ;; esac; done
kill -15 $(pgrep -f 'cfasbx/c' 2>/dev/null) >/dev/null 2>&1
sleep 1
if [ -e "$HOME/cfasbx/sbargotoken.log" ]; then
if [ "$(cat $HOME/cfasbx/argoproto 2>/dev/null)" = "dual" ]; then
nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol http2 run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &
nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol quic run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &
else
nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol $(cat $HOME/cfasbx/argoproto 2>/dev/null | sed "s/^dual$/http2/" || echo http2) run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &
fi
else
nohup $HOME/cfasbx/cloudflared tunnel --url http://localhost:$(cat $HOME/cfasbx/argoport.log 2>/dev/null) --edge-ip-version auto --no-autoupdate --protocol $(cat $HOME/cfasbx/argoproto 2>/dev/null | sed "s/^dual$/http2/" || echo http2) > $HOME/cfasbx/argo.log 2>&1 &
fi
}
if [ "$1" = "del" ]; then
cleandel
rm -rf sbx_update "$HOME/cfasbx" "$HOME/websbx"
echo "卸载完成"
echo "欢迎再次Cfasbx一键脚本" && sleep 2
echo
showmode
exit
elif [ "$1" = "rep" ]; then
cleandel
rm -rf "$HOME/cfasbx"/{sb.json,xr.json,sbargoym.log,sbargoym2.log,sbargotoken.log,argo.log,argoport.log,argoport2.log,argoproto,cdnym,name}
echo "Cfasbx重置协议完成，开始更新相关协议变量……" && sleep 2
echo
elif [ "$1" = "list" ]; then
cip
exit
elif [ "$1" = "upx" ]; then
for P in /proc/[0-9]*; do [ -L "$P/exe" ] || continue; TARGET=$(readlink -f "$P/exe" 2>/dev/null) || continue; case "$TARGET" in *"/cfasbx/x"*) kill "$(basename "$P")" 2>/dev/null ;; esac; done
kill -15 $(pgrep -f 'cfasbx/x' 2>/dev/null) >/dev/null 2>&1
upxray && xrestart && echo "Xray内核更新完成" && sleep 2 && cip
exit
elif [ "$1" = "ups" ]; then
for P in /proc/[0-9]*; do [ -L "$P/exe" ] || continue; TARGET=$(readlink -f "$P/exe" 2>/dev/null) || continue; case "$TARGET" in *"/cfasbx/s"*) kill "$(basename "$P")" 2>/dev/null ;; esac; done
kill -15 $(pgrep -f 'cfasbx/s' 2>/dev/null) >/dev/null 2>&1
upsingbox && sbrestart && echo "Sing-box内核更新完成" && sleep 2 && cip
exit
elif [ "$1" = "upa" ]; then
uparg "$2" && argorestart && echo "Cloudflared-argo更新完成" && sleep 5 && cip
exit
elif [ "$1" = "res" ]; then
for P in /proc/[0-9]*; do
[ -L "$P/exe" ] || continue
TARGET=$(readlink -f "$P/exe" 2>/dev/null) || continue
case "$TARGET" in
*"/cfasbx/s"*)
kill "$(basename "$P")" 2>/dev/null
sbrestart
;;
*"/cfasbx/x"*)
kill "$(basename "$P")" 2>/dev/null
xrestart
;;
*"/cfasbx/c"*)
kill "$(basename "$P")" 2>/dev/null
kill -15 $(pgrep -f 'cfasbx/c' 2>/dev/null) >/dev/null 2>&1
if [ -e "$HOME/cfasbx/sbargotoken.log" ]; then
if pidof systemd >/dev/null 2>&1; then
systemctl restart argo >/dev/null 2>&1
[ -e /etc/systemd/system/argo-quic.service ] && systemctl restart argo-quic >/dev/null 2>&1
elif command -v rc-service >/dev/null 2>&1; then
rc-service argo restart >/dev/null 2>&1
[ -e /etc/init.d/argo-quic ] && rc-service argo-quic restart >/dev/null 2>&1
else
if [ "$(cat $HOME/cfasbx/argoproto 2>/dev/null)" = "dual" ]; then
nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol http2 run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &
nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol quic run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &
else
nohup $HOME/cfasbx/cloudflared tunnel --no-autoupdate --edge-ip-version auto --protocol $(cat $HOME/cfasbx/argoproto 2>/dev/null | sed "s/^dual$/http2/" || echo http2) run --token $(cat $HOME/cfasbx/sbargotoken.log 2>/dev/null) >/dev/null 2>&1 &
fi
fi
else
nohup $HOME/cfasbx/cloudflared tunnel --url http://localhost:$(cat $HOME/cfasbx/argoport.log 2>/dev/null) --edge-ip-version auto --no-autoupdate --protocol $(cat $HOME/cfasbx/argoproto 2>/dev/null | sed "s/^dual$/http2/" || echo http2) > $HOME/cfasbx/argo.log 2>&1 &
fi
;;
esac
done
sleep 5 && echo "重启完成" && sleep 3 && cip
exit
fi
if ! find /proc/*/exe -type l 2>/dev/null | grep -E '/proc/[0-9]+/exe' | xargs -r readlink 2>/dev/null | grep -Eq 'cfasbx/(s|x)' && ! pgrep -f 'cfasbx/(s|x)' >/dev/null 2>&1; then
for P in /proc/[0-9]*; do if [ -L "$P/exe" ]; then TARGET=$(readlink -f "$P/exe" 2>/dev/null); if echo "$TARGET" | grep -qE '/cfasbx/c|/cfasbx/s|/cfasbx/x'; then PID=$(basename "$P"); kill "$PID" 2>/dev/null && echo "Killed $PID ($TARGET)" || echo "Could not kill $PID ($TARGET)"; fi; fi; done
kill -15 $(pgrep -f 'cfasbx/s' 2>/dev/null) $(pgrep -f 'cfasbx/c' 2>/dev/null) $(pgrep -f 'cfasbx/x' 2>/dev/null) >/dev/null 2>&1
if [ -z "$( (command -v curl >/dev/null 2>&1 && curl -s4m5 -k "$v46url" 2>/dev/null) || (command -v wget >/dev/null 2>&1 && timeout 3 wget -4 -qO- --tries=2 "$v46url" 2>/dev/null) )" ]; then
echo -e "nameserver 2a00:1098:2b::1\nnameserver 2a00:1098:2c::1" > /etc/resolv.conf
fi
if [ -n "$( (command -v curl >/dev/null 2>&1 && curl -s6m5 -k "$v46url" 2>/dev/null) || (command -v wget >/dev/null 2>&1 && timeout 3 wget -6 -qO- --tries=2 "$v46url" 2>/dev/null) )" ]; then
sendip="2606:4700:d0::a29f:c001"
xendip="[2606:4700:d0::a29f:c001]"
else
sendip="162.159.192.1"
xendip="162.159.192.1"
fi
echo "VPS系统：$op"
echo "CPU架构：$cpu"
echo "Cfasbx脚本未安装，开始安装…………" && sleep 1
if [ -n "$oap" ]; then
setenforce 0 >/dev/null 2>&1
iptables -P INPUT ACCEPT >/dev/null 2>&1
iptables -P FORWARD ACCEPT >/dev/null 2>&1
iptables -P OUTPUT ACCEPT >/dev/null 2>&1
iptables -F >/dev/null 2>&1
netfilter-persistent save >/dev/null 2>&1
echo
echo "iptables执行开放所有端口"
fi
ins
if [ -n "$sub" ]; then
subtokenipsub(){
if [ -z "$subid" ]; then
subtoken="$(cat "$HOME/cfasbx/uuid")"
else
subtoken="$subid"
fi
rm -rf $HOME/websbx/"$(cat $HOME/cfasbx/subtoken.log 2>/dev/null)"
echo $subtoken > $HOME/cfasbx/subtoken.log
}
subportipsub(){
if [ -z "$subpt" ]; then
if [ -n "$(cat "$HOME/cfasbx/subport.log" 2>/dev/null)" ]; then
subport=$(cat $HOME/cfasbx/subport.log)
else
subport=$(shuf -i 10000-65535 -n 1)
fi
else
subport="$subpt"
fi
echo $subport > $HOME/cfasbx/subport.log
}
subtokenipsub && subportipsub
echo "请稍后…………"
kill -15 $(pgrep -f 'websbx' 2>/dev/null) >/dev/null 2>&1
mkdir -p $HOME/websbx/"$(cat $HOME/cfasbx/subtoken.log 2>/dev/null)"
ln -sf $HOME/cfasbx/clmi.yaml $HOME/websbx/"$(cat $HOME/cfasbx/subtoken.log 2>/dev/null)"/clmi.yaml
ln -sf $HOME/cfasbx/sbox.json $HOME/websbx/"$(cat $HOME/cfasbx/subtoken.log 2>/dev/null)"/sbox.json
ln -sf $HOME/cfasbx/jhsub.txt $HOME/websbx/"$(cat $HOME/cfasbx/subtoken.log 2>/dev/null)"/jhsub.txt
if command -v apk >/dev/null 2>&1; then
busybox-extras httpd -f -p "$(cat $HOME/cfasbx/subport.log 2>/dev/null)" -h $HOME/websbx > /dev/null 2>&1 &
else
busybox httpd -f -p "$(cat $HOME/cfasbx/subport.log 2>/dev/null)" -h $HOME/websbx > /dev/null 2>&1 &
fi
sleep 5
if command -v apk >/dev/null 2>&1; then
cat > /etc/local.d/alpinesubsbx.start <<EOF
#!/bin/bash
sleep 10
busybox-extras httpd -f -p \$(cat $HOME/cfasbx/subport.log 2>/dev/null) -h $HOME/websbx > /dev/null 2>&1 &
EOF
chmod +x /etc/local.d/alpinesubsbx.start
rc-update add local default >/dev/null 2>&1
else
crontab -l 2>/dev/null > /tmp/crontab.tmp
sed -i '/websbx/d' /tmp/crontab.tmp
echo '@reboot sleep 10 && /bin/bash -c "busybox httpd -f -p $(cat $HOME/cfasbx/subport.log 2>/dev/null) -h $HOME/websbx > /dev/null 2>&1 &"' >> /tmp/crontab.tmp
crontab /tmp/crontab.tmp >/dev/null 2>&1
rm /tmp/crontab.tmp
fi
echo "本地IP订阅链接已更新完成"
fi
if [ -n "$hyjpt" ] && [ -n "$hyp" ]; then
echo
echo "设置Hysteria2协议的跳跃端口：$hyjpt"
iptables -t nat -F PREROUTING >/dev/null 2>&1
ip6tables -t nat -F PREROUTING >/dev/null 2>&1
hyport=$(cat "$HOME/cfasbx/port_hy2")
for port in $hyjpt; do
iptables -t nat -A PREROUTING -p udp --dport "$port" -j DNAT --to-destination :$hyport
ip6tables -t nat -A PREROUTING -p udp --dport "$port" -j DNAT --to-destination :$hyport
done
netfilter-persistent save >/dev/null 2>&1
if command -v rc-service >/dev/null 2>&1; then
rc-update show default 2>/dev/null | grep -q 'iptables' || rc-update add iptables >/dev/null 2>&1
rc-update show default 2>/dev/null | grep -q 'ip6tables' || rc-update add ip6tables >/dev/null 2>&1
rc-service iptables save >/dev/null 2>&1
rc-service ip6tables save >/dev/null 2>&1
fi
fi
savestartcmd
cip
echo
else
echo "Cfasbx脚本已安装"
echo
cfasbxstatus
echo
echo "相关快捷方式如下："
showmode
exit
fi
