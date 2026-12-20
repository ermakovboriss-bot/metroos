<p align="center"><img src="assets/metroos-logo.jpg" alt="MetroOS" width="240"></p>

<h1 align="center">MetroOS</h1>
<p align="center">Прошивка на базе OpenWrt для роутеров: веб-панель на русском, подписки, автоматизация.</p>

## Что это

MetroOS — набор надстроек и веб-панели поверх OpenWrt 25.12.6 для домашних роутеров на MediaTek Filogic и других платформах. Управление устройством, Wi-Fi, сетью и сервисами из браузера, без LuCI (для варианта `core`).

## Возможности

- веб-панель на русском: состояние, память, нагрузка, температура, процессы, службы;
- Wi-Fi 2.4/5 ГГц: SSID, пароль, включение/выключение каждого радио;
- LED-индикаторы: простые режимы (выкл, вкл, работа, VPN, простой);
- сеть: WAN DHCP/Static/PPPoE/L2TP/PPTP, режим моста с автооткатом, DHCP-сервер, DNS, проброс портов;
- подписки mieru (mita) и sing-box, переключение профилей;
- автоматизация: failover выходов, расписания;
- резервные копии настроек и обновление прошивки из панели;
- варианты сборки: `lite` (с LuCI), `core` (без LuCI), `standalone` (без привязки к панели), `ubootmod` (для AX3000T с OpenWrt U-Boot).

## Поддерживаемые модели

Xiaomi AX3000T (MediaTek Filogic 820; Qualcomm RD03v2 через kit), Cudy WR3000S / TR3000, Routerich AX3000, GL.iNet MT3000 / MT6000, Asus RT-AX59U, CMCC RAX3000M, H3C Magic NX30 Pro, JDCloud RE-CP-03, 360T7, Xiaomi Redmi AX6000, Zyxel EX5601-T0, Keenetic KN-3811.

## Версии

Текущая: **v.2.2.22**. История изменений — [CHANGELOG.md](CHANGELOG.md).

## Установка

Кратко: [INSTRUCTIONS.md](INSTRUCTIONS.md). Образы, манифест и SHA256:

- https://myclaude.mydata.su:8445/fw/
- https://myclaude.mydata.su:8445/fw/manifest.json

## Ссылки

- Портал: https://myclaude.mydata.su/portal/
- Каталог роутеров: https://myclaude.mydata.su/portal/routers
- Telegram: https://t.me/kvnvsem · бот https://t.me/kvnvsem_bot

## 💚 Поддержать проект

- Visa (Freedom Bank Kazakhstan): `4002 8900 5206 0625`
- Онлайн-платёж от 100 ₽: https://myclaude.mydata.su/portal/donate
