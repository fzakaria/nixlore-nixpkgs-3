From: "anjefu" <anjefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Refuse to install pkgs without specified license when allowUnfree = false
Date: Sun, 08 Jul 2018 21:10:28 +0000
Message-ID: <43231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43231
X-GitHub-Login: anjefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It appears there are currently over 2500 packages with no meta.license specified. When allowUnfree = false, they seem to still install without issue. I think nix should probably refuse to install them until their license has been specified, to avoid accidentally installing non-free packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43231
