From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde5 depends on qt4
Date: Fri, 19 Feb 2016 05:10:40 +0000
Message-ID: <13113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13113
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

environment.systemPackages in
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/kde5.nix
contains

```
pkgs.qt4 # qtconfig is the only way to set Qt 4 theme
```

Is there anyway to remove this dependency? Does it not stand to reason that if you install a qt4 application in kde5 that pkgs.qt4 is pulled in and so it is unnecessary to specify it here?

I am just tired of seeing qt4 being built here when I have no applications using it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13113
