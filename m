From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-appservice-irc: init at 0.3.1
Date: Sat, 23 Jul 2016 17:39:39 +0000
Message-ID: <17213.patch.250794366d7d@nixpkgs.nixlore.dev>
In-Reply-To: <17213@nixpkgs.nixlore.dev>
References: <17213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17213/commits/250794366d7dfbe770b1f042beee951b21b441a5
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |    1 +
 .../networking/matrix-appservice-irc.nix      |  625 ++
 .../servers/matrix-appservice-irc/default.nix |   31 +
 .../servers/matrix-appservice-irc/package.nix | 9836 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 5 files changed, 10495 insertions(+)
 create mode 100644 nixos/modules/services/networking/matrix-appservice-irc.nix
 create mode 100644 pkgs/servers/matrix-appservice-irc/default.nix
 create mode 100644 pkgs/servers/matrix-appservice-irc/package.nix

[nixlore: this patch is 340832 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/networking/matrix-appservice-irc.nix b/nixos/modules/services/networking/matrix-appservice-irc.nix
diff --git a/pkgs/servers/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-appservice-irc/default.nix
diff --git a/pkgs/servers/matrix-appservice-irc/package.nix b/pkgs/servers/matrix-appservice-irc/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/250794366d7dfbe770b1f042beee951b21b441a5.patch
