From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jd-gui fails (no error message)
Date: Tue, 04 Jul 2017 09:54:38 +0000
Message-ID: <27113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27113
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Can't start jd-gui at all.

PS: Dowloading the generic jar from http://jd.benow.ca/ work.

### Steps to reproduce

    nix-shell -p jd-gui
    jd-gui

There is no error messages what so ever. Exit code is 127.

(I've also tried installing with `nix-env`)

## Technical details

* System: NixOS: 17.03.1160.f2c4af4e3b (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1160.f2c4af4e3b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27113
