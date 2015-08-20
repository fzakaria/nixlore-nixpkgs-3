From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3: calendar and gtkdialog conflict
Date: Thu, 20 Aug 2015 13:20:48 +0000
Message-ID: <9369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9369
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
collision between ‘/nix/store/v5mlpd0bq3nxsx7h6fxj0ks535vfmm6w-gnome-calendar-3.16.2/share/icons/hicolor/icon-theme.cache’
and ‘/nix/store/g75h5dlk8rzym8ljgf4cgj04pl8m6zy6-gtkdialog-0.8.3/share/icons/hicolor/icon-theme.cache’;
use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
```

CC @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9369
