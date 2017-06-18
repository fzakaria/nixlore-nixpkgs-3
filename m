From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fcitx not working in QtWebkit applications
Date: Sun, 18 Jun 2017 12:40:55 +0000
Message-ID: <26696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26696
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fcitx is not reacting in QtWebkit applications like smtube or qutebrowser with the qtwebkit backend.
On the other side, it is working fine with regular Qt applications like qutebrowser with the default webengine.
Not sure of what could be the cause, but there have been a few problems between fcitx and Qt in the past.

Note: Ibus is working fine with qtwebkit.

This is not really a hurry, but it would be nice to have this fixed for fcitx users. ( like myself :) )

cc @abbradar @ttuegel 

### Steps to reproduce

Using fcitx in smtube or any other application using qtwebkit.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: 1.11.10
* Nixpkgs version: 17.09pre109180.0d4431cfe9
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26696
