From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotify-server: 2.0.15 -> 2.0.16
Date: Sun, 10 May 2020 20:14:45 +0000
Message-ID: <87537.patch.f4718f4e6bd1@nixpkgs.nixlore.dev>
In-Reply-To: <87537@nixpkgs.nixlore.dev>
References: <87537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87537/commits/f4718f4e6bd1006c29430b165dd2fdc85f6c973d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotify/default.nix    |    4 +
 pkgs/servers/gotify/mod-sha.nix    |    2 +-
 pkgs/servers/gotify/package.json   |   44 +-
 pkgs/servers/gotify/source-sha.nix |    2 +-
 pkgs/servers/gotify/version.nix    |    2 +-
 pkgs/servers/gotify/yarndeps.nix   | 5264 ++++++++++++++++------------
 6 files changed, 2965 insertions(+), 2353 deletions(-)

[nixlore: this patch is 378589 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
diff --git a/pkgs/servers/gotify/mod-sha.nix b/pkgs/servers/gotify/mod-sha.nix
diff --git a/pkgs/servers/gotify/package.json b/pkgs/servers/gotify/package.json
diff --git a/pkgs/servers/gotify/source-sha.nix b/pkgs/servers/gotify/source-sha.nix
diff --git a/pkgs/servers/gotify/version.nix b/pkgs/servers/gotify/version.nix
diff --git a/pkgs/servers/gotify/yarndeps.nix b/pkgs/servers/gotify/yarndeps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f4718f4e6bd1006c29430b165dd2fdc85f6c973d.patch
