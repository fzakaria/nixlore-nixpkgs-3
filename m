From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-ui: init at 0.7.0
Date: Tue, 28 Apr 2020 06:00:04 +0000
Message-ID: <86169.patch.5e1cf2dbc31a@nixpkgs.nixlore.dev>
In-Reply-To: <86169@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169/commits/5e1cf2dbc31ad4fffa3e019b33f696da76eefcbe
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gopass-ui/default.nix  |   221 +
 .../nixify-node-deps-from-pkg-src.sh          |     6 +
 .../misc/gopass-ui/nixify-node-deps.sh        |    46 +
 .../misc/gopass-ui/node-composition.nix       |    17 +
 .../misc/gopass-ui/node-dependencies.nix      |   205 +
 .../misc/gopass-ui/node-packages.nix          | 16007 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 7 files changed, 16504 insertions(+)
 create mode 100644 pkgs/applications/misc/gopass-ui/default.nix
 create mode 100755 pkgs/applications/misc/gopass-ui/nixify-node-deps-from-pkg-src.sh
 create mode 100755 pkgs/applications/misc/gopass-ui/nixify-node-deps.sh
 create mode 100644 pkgs/applications/misc/gopass-ui/node-composition.nix
 create mode 100644 pkgs/applications/misc/gopass-ui/node-dependencies.nix
 create mode 100644 pkgs/applications/misc/gopass-ui/node-packages.nix

[nixlore: this patch is 608012 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/gopass-ui/default.nix b/pkgs/applications/misc/gopass-ui/default.nix
diff --git a/pkgs/applications/misc/gopass-ui/nixify-node-deps-from-pkg-src.sh b/pkgs/applications/misc/gopass-ui/nixify-node-deps-from-pkg-src.sh
diff --git a/pkgs/applications/misc/gopass-ui/nixify-node-deps.sh b/pkgs/applications/misc/gopass-ui/nixify-node-deps.sh
diff --git a/pkgs/applications/misc/gopass-ui/node-composition.nix b/pkgs/applications/misc/gopass-ui/node-composition.nix
diff --git a/pkgs/applications/misc/gopass-ui/node-dependencies.nix b/pkgs/applications/misc/gopass-ui/node-dependencies.nix
diff --git a/pkgs/applications/misc/gopass-ui/node-packages.nix b/pkgs/applications/misc/gopass-ui/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5e1cf2dbc31ad4fffa3e019b33f696da76eefcbe.patch
