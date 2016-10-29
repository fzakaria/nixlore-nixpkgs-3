From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Drop nodejs-4_x and packages
Date: Sat, 29 Oct 2016 09:26:24 +0000
Message-ID: <19966.patch.4398cb07e5a8@nixpkgs.nixlore.dev>
In-Reply-To: <19966@nixpkgs.nixlore.dev>
References: <19966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19966/commits/4398cb07e5a84dbef2d5eccaee2b9d772eab93f4
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v4.nix          |    16 -
 pkgs/development/node-packages/default-v4.nix |    50 -
 pkgs/development/node-packages/generate.sh    |     1 -
 .../node-packages/node-packages-v4.nix        | 36709 ----------------
 pkgs/top-level/all-packages.nix               |    19 +-
 5 files changed, 6 insertions(+), 36789 deletions(-)
 delete mode 100644 pkgs/development/node-packages/composition-v4.nix
 delete mode 100644 pkgs/development/node-packages/default-v4.nix
 delete mode 100644 pkgs/development/node-packages/node-packages-v4.nix

[nixlore: this patch is 1270525 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v4.nix b/pkgs/development/node-packages/composition-v4.nix
diff --git a/pkgs/development/node-packages/default-v4.nix b/pkgs/development/node-packages/default-v4.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4398cb07e5a84dbef2d5eccaee2b9d772eab93f4.patch
