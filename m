From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delete .orig files that somehow got commited
Date: Wed, 03 Sep 2014 07:40:25 +0000
Message-ID: <3947.patch.bc0cf2e7652b@nixpkgs.nixlore.dev>
In-Reply-To: <3947@nixpkgs.nixlore.dev>
References: <3947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3947/commits/bc0cf2e7652b6b3988f9c55211c77835bb8e1f91
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix.orig   |   372 -
 pkgs/top-level/all-packages.nix.orig | 11653 -------------------------
 2 files changed, 12025 deletions(-)
 delete mode 100644 nixos/modules/module-list.nix.orig
 delete mode 100644 pkgs/top-level/all-packages.nix.orig

[nixlore: this patch is 387896 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix.orig b/nixos/modules/module-list.nix.orig
diff --git a/pkgs/top-level/all-packages.nix.orig b/pkgs/top-level/all-packages.nix.orig

The whole patch: https://github.com/NixOS/nixpkgs/commit/bc0cf2e7652b6b3988f9c55211c77835bb8e1f91.patch
