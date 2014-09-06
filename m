From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bittorrent: Remove reference to deleted package.
Date: Sat, 06 Sep 2014 10:34:59 +0000
Message-ID: <3987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3987
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs/pkgs/tools/networking/p2p/bittorrent no longer exists, so there shouldn't be a reference to it from all-packages.nix, makes nix-env (etc.) sad.

See b420eeba44c8428bf90f4655d94cc336c49ffec4

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3987
base-commit: 958c1c68c2c9b766a0dec06b1a372ff731fcd811
