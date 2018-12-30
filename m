From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] codimd: remove
Date: Sun, 30 Dec 2018 23:11:23 +0000
Message-ID: <53092.patch.d0206a313962@nixpkgs.nixlore.dev>
In-Reply-To: <53092@nixpkgs.nixlore.dev>
References: <53092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53092/commits/d0206a313962cbf529e070368117aa8ced893f79
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |     1 -
 nixos/modules/services/web-apps/codimd.nix    |   920 -
 nixos/tests/all-tests.nix                     |     1 -
 nixos/tests/codimd.nix                        |    54 -
 .../web-apps/codimd/CodeMirror/default.nix    |    46 -
 .../web-apps/codimd/CodeMirror/deps.json      |     8 -
 .../web-apps/codimd/CodeMirror/generate.sh    |     7 -
 .../codimd/CodeMirror/node-packages.nix       |  1459 --
 .../web-apps/codimd/CodeMirror/node.nix       |    17 -
 pkgs/servers/web-apps/codimd/default.nix      |   156 -
 pkgs/servers/web-apps/codimd/deps.json        |   150 -
 pkgs/servers/web-apps/codimd/generate.sh      |     7 -
 .../servers/web-apps/codimd/node-packages.nix | 17911 ----------------
 pkgs/servers/web-apps/codimd/node.nix         |    17 -
 pkgs/top-level/all-packages.nix               |     2 -
 15 files changed, 20756 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/codimd.nix
 delete mode 100644 nixos/tests/codimd.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/default.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/deps.json
 delete mode 100755 pkgs/servers/web-apps/codimd/CodeMirror/generate.sh
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/node.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/default.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/deps.json
 delete mode 100755 pkgs/servers/web-apps/codimd/generate.sh
 delete mode 100644 pkgs/servers/web-apps/codimd/node-packages.nix
 delete mode 100644 pkgs/servers/web-apps/codimd/node.nix

[nixlore: this patch is 721967 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/web-apps/codimd.nix b/nixos/modules/services/web-apps/codimd.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/codimd.nix b/nixos/tests/codimd.nix
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/default.nix b/pkgs/servers/web-apps/codimd/CodeMirror/default.nix
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/deps.json b/pkgs/servers/web-apps/codimd/CodeMirror/deps.json
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/generate.sh b/pkgs/servers/web-apps/codimd/CodeMirror/generate.sh
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix b/pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/node.nix b/pkgs/servers/web-apps/codimd/CodeMirror/node.nix
diff --git a/pkgs/servers/web-apps/codimd/default.nix b/pkgs/servers/web-apps/codimd/default.nix
diff --git a/pkgs/servers/web-apps/codimd/deps.json b/pkgs/servers/web-apps/codimd/deps.json
diff --git a/pkgs/servers/web-apps/codimd/generate.sh b/pkgs/servers/web-apps/codimd/generate.sh
diff --git a/pkgs/servers/web-apps/codimd/node-packages.nix b/pkgs/servers/web-apps/codimd/node-packages.nix
diff --git a/pkgs/servers/web-apps/codimd/node.nix b/pkgs/servers/web-apps/codimd/node.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d0206a313962cbf529e070368117aa8ced893f79.patch
