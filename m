From: "nicowilliams-work" <nicowilliams-work@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LyX should support more spellcheckers
Date: Mon, 20 May 2019 19:49:02 +0000
Message-ID: <61761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61761
X-GitHub-Login: nicowilliams-work
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The lyx recipe uses hunspell, but hunspell is not very good

### Steps to reproduce

0. nix-env --install --attr nixpkgs.lyx nixpkgs.hunspell nixpkgs.hunspellDicts.en-us
1. configure LyX to use Hunspell
2. be annoyed by Hunspell's limitations

The recipe in question is [pkgs/applications/misc/lyx/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/lyx/default.nix).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61761
