From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some Linux games on Steam not working
Date: Mon, 06 Feb 2017 12:23:00 +0000
Message-ID: <22493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22493
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This weekend I tried these games, all deadlocked in the menu or character selection.
- Nyheim
- Oh...Sir! The Insult Simulator
- Reigns
- Unturned (free to play)

You don't have to be worried to waste money in case you want to test a game. I have had no problem when requesting refunds, just go to https://help.steampowered.com/en/.

I have played these games and found no issues with them:
- Dota 2
- Counter-Strike
- TIS-100
- World of goo
- Faster Than Light
- You Must Build a Boat
- Risk of Rain

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.03pre99759.f66d782 (Gorilla)

* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.6

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.03pre99759.f66d782"

* Integrated graphics card, `lspci | grep -i vga`
00:02.0 VGA compatible controller: Intel Corporation HD Graphics 530 (rev 06)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22493
