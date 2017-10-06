From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: filezilla - popup "An assertion failed!"
Date: Fri, 06 Oct 2017 06:13:04 +0000
Message-ID: <30151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30151
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using Nixos Unstable Small channel with KDE I noticed that filezilla now at every startup has a popup that can't be disabled permanently. Not sure if that happens for other desktops as well - it seems to be related to GTK.

https://images.sjau.ch/img/70890fe6.png

Even if I uncheck that "Show this dialog the next time" it will popup again.

### Steps to reproduce

0. Run KDE (maybe not necessary)
1. Install Filezilla
2. Start Filezilla

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre117305.88fc0e4610 (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre117305.88fc0e4610"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30151
