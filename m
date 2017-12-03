From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dillinger: init at 2017-10-08
Date: Sun, 03 Dec 2017 14:07:34 +0000
Message-ID: <32275.patch.87200b16b2a3@nixpkgs.nixlore.dev>
In-Reply-To: <32275@nixpkgs.nixlore.dev>
References: <32275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32275/commits/87200b16b2a3509374277676b47bbcb3d802b01a
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/dillinger/default.nix   |   128 +
 pkgs/servers/web-apps/dillinger/deps.json     |    52 +
 pkgs/servers/web-apps/dillinger/generate.sh   |     7 +
 .../web-apps/dillinger/node-packages.nix      | 11161 ++++++++++++++++
 pkgs/servers/web-apps/dillinger/node.nix      |    16 +
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 11366 insertions(+)
 create mode 100644 pkgs/servers/web-apps/dillinger/default.nix
 create mode 100644 pkgs/servers/web-apps/dillinger/deps.json
 create mode 100755 pkgs/servers/web-apps/dillinger/generate.sh
 create mode 100644 pkgs/servers/web-apps/dillinger/node-packages.nix
 create mode 100644 pkgs/servers/web-apps/dillinger/node.nix

[nixlore: this patch is 405183 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/dillinger/default.nix b/pkgs/servers/web-apps/dillinger/default.nix
diff --git a/pkgs/servers/web-apps/dillinger/deps.json b/pkgs/servers/web-apps/dillinger/deps.json
diff --git a/pkgs/servers/web-apps/dillinger/generate.sh b/pkgs/servers/web-apps/dillinger/generate.sh
diff --git a/pkgs/servers/web-apps/dillinger/node-packages.nix b/pkgs/servers/web-apps/dillinger/node-packages.nix
diff --git a/pkgs/servers/web-apps/dillinger/node.nix b/pkgs/servers/web-apps/dillinger/node.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/87200b16b2a3509374277676b47bbcb3d802b01a.patch
