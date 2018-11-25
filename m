From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No icons in KDE applications running outside Plasma
Date: Sun, 25 Nov 2018 20:07:42 +0000
Message-ID: <25762.c441468689@nixpkgs.nixlore.dev>
In-Reply-To: <25762@nixpkgs.nixlore.dev>
References: <25762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25762#issuecomment-441468689
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I need any additional packages for icons to show? Does anyone know which ones?

Output of `QT_QPA_PLATFORMTHEME=kde dolphin`:

```
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "stash"
Icon theme "breeze" not found.
Icon theme "breeze" not found.
Error: standard icon theme "breeze" not found!
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "mtp"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "mtp"
kf5.kio.core: Refilling KProtocolInfoFactory cache in the hope to find "mtp"
org.kde.dolphin: Ignore KIO url: QUrl("timeline:/today")
org.kde.dolphin: Ignore KIO url: QUrl("timeline:/yesterday")
org.kde.dolphin: Ignore KIO url: QUrl("timeline:/thismonth")
org.kde.dolphin: Ignore KIO url: QUrl("timeline:/lastmonth")
org.kde.dolphin: Ignore KIO url: QUrl("search:/documents")
org.kde.dolphin: Ignore KIO url: QUrl("search:/images")
org.kde.dolphin: Ignore KIO url: QUrl("search:/audio")
org.kde.dolphin: Ignore KIO url: QUrl("search:/videos")
qt.accessibility.core: Cannot create accessible child interface for object:  PlacesView(0x19b89c0)  index:  20
QPixmap::scaled: Pixmap is a null pixmap
QPixmap::scaled: Pixmap is a null pixmap
QPixmap::scaled: Pixmap is a null pixmap

```
