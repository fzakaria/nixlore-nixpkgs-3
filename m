From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodejs-8_x: Drop package
Date: Fri, 05 Jul 2019 11:25:21 +0000
Message-ID: <64336.patch.9e9c6de50cf2@nixpkgs.nixlore.dev>
In-Reply-To: <64336@nixpkgs.nixlore.dev>
References: <64336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64336/commits/9e9c6de50cf24cd7fa7ba847fa3d5d4b6c83ea42
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be EOL within the support period of 19.09
---
 nixos/doc/manual/release-notes/rl-1909.xml    |     5 +
 .../instant-messengers/rambox/bare.nix        |     6 +-
 .../mobile/titaniumenv/default.nix            |     2 +-
 .../node-packages/composition-v8.nix          |    17 -
 pkgs/development/node-packages/default-v8.nix |    27 -
 .../node-packages/node-packages-v8.json       |    13 -
 .../node-packages/node-packages-v8.nix        | 10075 ----------------
 pkgs/development/web/nodejs/v8.nix            |    10 -
 pkgs/development/web/remarkjs/nodepkgs.nix    |     2 +-
 pkgs/misc/base16-builder/node-packages.nix    |     2 +-
 .../web-apps/cryptpad/node-packages.nix       |     4 +-
 pkgs/tools/networking/airfield/node.nix       |     2 +-
 pkgs/tools/package-management/nixui/nixui.nix |     2 +-
 .../security/bitwarden-cli/node-packages.nix  |     2 +-
 pkgs/top-level/all-packages.nix               |     9 +-
 15 files changed, 17 insertions(+), 10161 deletions(-)
 delete mode 100644 pkgs/development/node-packages/composition-v8.nix
 delete mode 100644 pkgs/development/node-packages/default-v8.nix
 delete mode 100644 pkgs/development/node-packages/node-packages-v8.json
 delete mode 100644 pkgs/development/node-packages/node-packages-v8.nix
 delete mode 100644 pkgs/development/web/nodejs/v8.nix

[nixlore: this patch is 358659 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
diff --git a/pkgs/applications/networking/instant-messengers/rambox/bare.nix b/pkgs/applications/networking/instant-messengers/rambox/bare.nix
diff --git a/pkgs/development/mobile/titaniumenv/default.nix b/pkgs/development/mobile/titaniumenv/default.nix
diff --git a/pkgs/development/node-packages/composition-v8.nix b/pkgs/development/node-packages/composition-v8.nix
diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
diff --git a/pkgs/development/web/nodejs/v8.nix b/pkgs/development/web/nodejs/v8.nix
diff --git a/pkgs/development/web/remarkjs/nodepkgs.nix b/pkgs/development/web/remarkjs/nodepkgs.nix
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
diff --git a/pkgs/servers/web-apps/cryptpad/node-packages.nix b/pkgs/servers/web-apps/cryptpad/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/security/bitwarden-cli/node-packages.nix b/pkgs/tools/security/bitwarden-cli/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9e9c6de50cf24cd7fa7ba847fa3d5d4b6c83ea42.patch
