From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Albert help request]: open file with nautilus instead of chrome
Date: Sat, 06 May 2017 14:22:19 +0000
Message-ID: <25556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25556
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Albert is opening files in `chrome` instead of nautilus

### Steps to reproduce
(using a tiling manager such as xmonad, not a complete gnome environment)
- Install albert
- Install nautilus
- Install google-chrome
- Open Albert (`ctrl-space` and type a name of a folder or file)

## Technical details

* System: 17.03.1098.a162c6c828 (Gorilla)
* Nix version: 1.11.8

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25556
