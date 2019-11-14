From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable KDE integration in LibreOffice
Date: Thu, 14 Nov 2019 11:32:21 +0000
Message-ID: <73387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73387
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

LibreOffice has new KDE integration. This can be enabled with `--enable-qt5 --enable-kde5`.

Enabling these flags lets LibreOffice detect the appropriate integration. On Plasma, it will use Qt widgets. On GNOME it will use GTK widgets.

Here is the latest talk describing this improvement.
https://conf.linuxappsummit.org/en/LAS2019/public/events/60

**Metadata**

* homepage URL: https://www.libreoffice.org/
* source URL: https://donate.libreoffice.org/home/dl/src/6.3.3/all/libreoffice-6.3.3.2.tar.xz?idx=1
* license: MPLv2.0 (secondary license GPL, LGPLv3+ or Apache License 2.0)[9]
* platforms: all

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73387
