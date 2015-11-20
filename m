From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] [WIP] Add: dunst service
Date: Fri, 20 Nov 2015 11:56:21 +0000
Message-ID: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Service defintion for dunst.

Somehow I cannot build my system with this (`nixos-rebuild build -I nixpkgs=...` gives me `error: The option`services.dunst' defined in `/nix/store/.../dunst.nix' does not exist`).

Maybe someone can investigate?

Tests will follow...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11167
base-commit: ab7f92bf6905da15c865b31dc3b620e23f0d2097
