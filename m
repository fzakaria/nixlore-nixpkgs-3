From: "Simon Weber" <sweber2342@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zigbee2mqtt: init at 1.14.1
Date: Wed, 30 Oct 2019 19:49:58 +0000
Message-ID: <72320.patch.85091e0181cb@nixpkgs.nixlore.dev>
In-Reply-To: <72320@nixpkgs.nixlore.dev>
References: <72320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72320/commits/85091e0181cb245f2de76e0164a245a7e7c7cacf
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zigbee2mqtt/default.nix       |    33 +
 pkgs/servers/zigbee2mqtt/deps.sh           |    15 +
 pkgs/servers/zigbee2mqtt/node-packages.nix | 10599 +++++++++++++++++++
 pkgs/servers/zigbee2mqtt/node.nix          |    17 +
 pkgs/top-level/all-packages.nix            |     2 +
 5 files changed, 10666 insertions(+)
 create mode 100644 pkgs/servers/zigbee2mqtt/default.nix
 create mode 100755 pkgs/servers/zigbee2mqtt/deps.sh
 create mode 100644 pkgs/servers/zigbee2mqtt/node-packages.nix
 create mode 100644 pkgs/servers/zigbee2mqtt/node.nix

[nixlore: this patch is 421228 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
diff --git a/pkgs/servers/zigbee2mqtt/deps.sh b/pkgs/servers/zigbee2mqtt/deps.sh
diff --git a/pkgs/servers/zigbee2mqtt/node-packages.nix b/pkgs/servers/zigbee2mqtt/node-packages.nix
diff --git a/pkgs/servers/zigbee2mqtt/node.nix b/pkgs/servers/zigbee2mqtt/node.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/85091e0181cb245f2de76e0164a245a7e7c7cacf.patch
