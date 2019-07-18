From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: 0.3.0 -> 0.4.1
Date: Thu, 18 Jul 2019 09:14:30 +0000
Message-ID: <63889.c512734589@nixpkgs.nixlore.dev>
In-Reply-To: <63889@nixpkgs.nixlore.dev>
References: <63889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63889#issuecomment-512734589
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @JohnAZoidberg, that helped a huge deal :D

@peterhoeg, I apologise for the late reply.

The window does not open, and this is what I get:

```
[nix-shell:~/.cache/nix-review/pr-63889]$ ./results/elisa/bin/elisa
Invalid Context= "panel" line for icon theme:  "/home/hook/.local/share/icons/Oranchelo/panel/22/"
Icon theme "gnome" not found.
QQmlApplicationEngine failed to load component
qrc:/qml/ElisaMainWindow.qml:23 plugin cannot be loaded for module "org.kde.elisa": Cannot load library /nix/store/9z77qrxnlzqak94f39phb69vag6b8gn1-elisa-0.3.0/lib/qt-5.12/qml/org/kde/elisa/libelisaqmlplugin.so: (/nix/store/9z77qrxnlzqak94f39phb69vag6b8gn1-elisa-0.3.0/lib/qt-5.12/qml/org/kde/elisa/libelisaqmlplugin.so: undefined symbol: _ZTI19AllAlbumsProxyModel)
```
