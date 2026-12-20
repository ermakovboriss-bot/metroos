#!/bin/sh
# Разворачивание MetroOS на Xiaomi AX3000T RD03v2 (Qualcomm, community OpenWrt).
# Запускать на роутере по SSH от root:
#   wget -q -O /tmp/qualcomm-deploy.sh https://myclaude.mydata.su:8445/fw/qualcomm-deploy.sh
#   sh /tmp/qualcomm-deploy.sh
set -x

KIT_URL="${KIT_URL:-https://myclaude.mydata.su:8445/fw/qualcomm-kit.tgz}"

wget -q -O /tmp/kit.tgz "$KIT_URL" && tar xzf /tmp/kit.tgz -C / && echo kit_ok || { echo kit_fail; exit 1; }

grep -q '^mita:' /etc/passwd || {
	echo 'mita:x:1000:1000:mita:/var/run/mita:/bin/false' >> /etc/passwd
	echo 'mita:!::0:99999:7:::' >> /etc/shadow
	echo 'mita:x:1000:' >> /etc/group
}
mkdir -p /var/run/mita /etc/mita/profiles /etc/mita/inbox /etc/sing-box/inbox /etc/xray/inbox /etc/xray/subs
chown mita:mita /var/run/mita
chmod 0775 /var/run/mita

chmod 0755 /usr/bin/sing-box /usr/bin/mieru 2>/dev/null
for f in /etc/init.d/sing-box /etc/init.d/mita /etc/init.d/panel-tunnel-setup /etc/init.d/metro-led /etc/init.d/metro-bridge-rollback; do
	[ -f "$f" ] && chmod 0755 "$f"
done
for f in /usr/libexec/*; do
	[ -f "$f" ] && chmod 0755 "$f"
done
chmod 0755 /www/cgi-bin/api 2>/dev/null

/etc/init.d/mita enable
/etc/init.d/mita start
/etc/init.d/sing-box enable
/etc/init.d/sing-box start
[ -f /etc/init.d/metro-led ] && { /etc/init.d/metro-led enable; /etc/init.d/metro-led start; }
[ -x /usr/libexec/metro-schedule ] && /usr/libexec/metro-schedule apply
/etc/init.d/cron restart 2>/dev/null

# привести конфиг sing-box к текущей схеме: селекторы proxy/auto, mieru-out,
# Clash API на 127.0.0.1:9090, плавное переключение без обрыва
[ -x /usr/libexec/sb-sub ] && /usr/libexec/sb-sub rebuild

sleep 10
echo ---state
pidof mieru
pidof sing-box
netstat -ltn | grep -E ':(1080|1602|2080) ' | head -n 5

echo ---tests
curl -sS -m 8 -x socks5h://127.0.0.1:1080 -o /dev/null -w 'mita http=%{http_code}\n' https://cp.cloudflare.com/generate_204 2>&1
curl -sS -m 8 -x socks5h://127.0.0.1:2080 -o /dev/null -w 'proxy http=%{http_code}\n' https://www.gstatic.com/generate_204 2>&1

echo ---web
curl -s -o /dev/null -w 'metro_ui=%{http_code}\n' http://127.0.0.1/metro/index.html
curl -s -m 8 'http://127.0.0.1/cgi-bin/api?action=status' | head -c 200
echo
