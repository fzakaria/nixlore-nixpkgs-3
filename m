From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson cross compile to windows does not work
Date: Thu, 14 Nov 2019 21:01:22 +0000
Message-ID: <73420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73420
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[1] milan@nixos> nix-build '<nixpkgs>' -A pkgsCross.mingwW64.meson                                                   /etc/nixos/nixpkgs
warning: Nix search path entry '/etc/nixos/overlay' does not exist, ignoring
error: attribute 'targetPlatform' missing, at /etc/nixos/nixpkgs/pkgs/development/tools/build-managers/meson/default.nix:70:17
(use '--show-trace' to show detailed location information)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73420
