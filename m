From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Evolution_doesn=E2=80=99t_see_installed_Aspell_dictionaries?=
Date: Fri, 01 Sep 2017 10:29:02 +0000
Message-ID: <28815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28815
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the Evolution mail client, I can only see a “Hebrew” dictionary, while EN and DE are installed in the system.

Setting `ASPELL_CONF="dict-dir /run/current-system/sw/lib/aspell"` doesn’t help either.

### Steps to reproduce

1. Install the following packages: `gnome3.evolution`, `aspell`, `aspellDicts.en`, `aspellDicts.de`.
1. Open Evolution and go to Edit → Preferences → Editor → Spell checking.
1. There, you can only see Hebrew.

## Technical details

* System: 17.03.1700.51a83266d1 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.03.1700.51a83266d1"
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28815
