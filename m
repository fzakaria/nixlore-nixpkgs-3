From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] codimd: init at 1.2.0
Date: Fri, 14 Sep 2018 16:17:34 +0000
Message-ID: <46655.patch.e71ae6278b9a@nixpkgs.nixlore.dev>
In-Reply-To: <46655@nixpkgs.nixlore.dev>
References: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655/commits/e71ae6278b9a71e687ce989c31c1fc1f292b1a12
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/codimd/CodeMirror/default.nix    |    46 +
 .../web-apps/codimd/CodeMirror/deps.json      |     8 +
 .../web-apps/codimd/CodeMirror/generate.sh    |     7 +
 .../codimd/CodeMirror/node-packages.nix       |  1459 ++
 .../web-apps/codimd/CodeMirror/node.nix       |    17 +
 pkgs/servers/web-apps/codimd/default.nix      |   156 +
 pkgs/servers/web-apps/codimd/deps.json        |   150 +
 pkgs/servers/web-apps/codimd/generate.sh      |     7 +
 .../servers/web-apps/codimd/node-packages.nix | 17911 ++++++++++++++++
 pkgs/servers/web-apps/codimd/node.nix         |    17 +
 pkgs/top-level/all-packages.nix               |     2 +
 11 files changed, 19780 insertions(+)
 create mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/default.nix
 create mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/deps.json
 create mode 100755 pkgs/servers/web-apps/codimd/CodeMirror/generate.sh
 create mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix
 create mode 100644 pkgs/servers/web-apps/codimd/CodeMirror/node.nix
 create mode 100644 pkgs/servers/web-apps/codimd/default.nix
 create mode 100644 pkgs/servers/web-apps/codimd/deps.json
 create mode 100755 pkgs/servers/web-apps/codimd/generate.sh
 create mode 100644 pkgs/servers/web-apps/codimd/node-packages.nix
 create mode 100644 pkgs/servers/web-apps/codimd/node.nix

[nixlore: this patch is 690075 bytes, so its hunks are left out. The file headers below are complete.]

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

The whole patch: https://github.com/NixOS/nixpkgs/commit/e71ae6278b9a71e687ce989c31c1fc1f292b1a12.patch
