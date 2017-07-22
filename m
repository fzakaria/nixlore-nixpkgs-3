From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: unable to use/display desktop icons
Date: Sat, 22 Jul 2017 10:57:23 +0000
Message-ID: <27562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27562
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In GNOME 3, it’s not possible to display any system icons and/or user files (from `~/Desktop/`) in the desktop view.

### Steps to reproduce

1. Install GNOME 3.
1. Open `gnome-tweak-tools` → Desktop → turn on desktop icons → select a few, e.g. Trash.
1. Optionally, copy some files to `~/Desktop/`.
1. Display desktop.
1. It’s empty.
1. Optionally, verify that `gnome-tweak-tools` work by opening `dconf-editor` and looking at `/org/gnome/desktop/background/show-desktop-icons`.

## Technical details

* System: 17.03.1535.8e75b4dc7b (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: "17.03.1535.8e75b4dc7b"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27562
