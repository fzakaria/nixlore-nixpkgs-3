From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos module for dunst
Date: Wed, 26 Sep 2018 17:58:07 +0000
Message-ID: <47398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47398
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The dunst notification daemon currently doesn't have a nixos module. This prevents users from setting system wide dunst configuration declaratively in their nix config.

My own custom module (https://gitlab.com/xaverdh/my-nixos-config/blob/master/dunst.nix) might serve as a starting point (feel free to copy things from there). Its probably overkill, and unmaintainable in the current state though, since it served as an experiment with the module system for me.

The minimal implementation would be, to add an option to inject custom configuration into dunsts command line or a system wide config file.


cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47398
