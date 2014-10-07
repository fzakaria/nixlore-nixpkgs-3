From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Tue, 07 Oct 2014 15:55:41 +0000
Message-ID: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` journalctl
Oct 07 17:48:26 luz3 gnome-keyring-daemon[1898]: couldn't connect to dbus session bus: /nix/store/rz76dzpmrnh36dm1brdanfmyx6j02k1y-dbus-libs-1.8.6/bin/dbus-launch terminated abnormally without any error message
```

@lethalman is that something you've heard about?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4414
