From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-install cannot run unattended because interactive passwd
Date: Wed, 30 Mar 2016 03:52:36 +0000
Message-ID: <14312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14312
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-install.sh#L260

Feature request: Add a runtime argument to nix-install (e.g. --root-passwd PASS) to enable automated calls of nix-install.  Examples of where this would be useful include: building Docker images, running unattended nixos-in-place [1].

[1] https://github.com/jeaye/nixos-in-place/issues/10

If there's some creative hack to workaround this, please let me know ..  Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14312
