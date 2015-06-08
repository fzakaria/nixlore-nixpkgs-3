From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ripple-data-api: use new importer from ripple historical database, that actually works
Date: Mon, 08 Jun 2015 11:32:31 +0000
Message-ID: <8225.patch.376446bf0755@nixpkgs.nixlore.dev>
In-Reply-To: <8225@nixpkgs.nixlore.dev>
References: <8225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8225/commits/376446bf075594fa8d440f2fed3b62d7f26fd97e
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/ripple-data-api.nix |  122 +-
 pkgs/servers/rippled/data-api.nix             |   25 -
 pkgs/top-level/node-packages-generated.nix    | 5462 ++++++++++-------
 pkgs/top-level/node-packages.json             |    3 +-
 pkgs/top-level/node-packages.nix              |    1 +
 5 files changed, 3375 insertions(+), 2238 deletions(-)
 delete mode 100644 pkgs/servers/rippled/data-api.nix

[nixlore: this patch is 367101 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/misc/ripple-data-api.nix b/nixos/modules/services/misc/ripple-data-api.nix
diff --git a/pkgs/servers/rippled/data-api.nix b/pkgs/servers/rippled/data-api.nix
diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/376446bf075594fa8d440f2fed3b62d7f26fd97e.patch
