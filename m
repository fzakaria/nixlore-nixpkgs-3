From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gotify-server: init at 2.0.10
Date: Sat, 05 Oct 2019 09:09:02 +0000
Message-ID: <70441.patch.a66e5106fd07@nixpkgs.nixlore.dev>
In-Reply-To: <70441@nixpkgs.nixlore.dev>
References: <70441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70441/commits/a66e5106fd07bbf1d240dec02d9e50da153fe983
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gotify/default.nix         |    55 +
 pkgs/servers/gotify/package.json        |    80 +
 pkgs/servers/gotify/ui.nix              |    25 +
 pkgs/servers/gotify/update-yarn-deps.sh |    20 +
 pkgs/servers/gotify/yarndeps.nix        | 11845 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |     2 +
 6 files changed, 12027 insertions(+)
 create mode 100644 pkgs/servers/gotify/default.nix
 create mode 100644 pkgs/servers/gotify/package.json
 create mode 100644 pkgs/servers/gotify/ui.nix
 create mode 100755 pkgs/servers/gotify/update-yarn-deps.sh
 create mode 100644 pkgs/servers/gotify/yarndeps.nix

[nixlore: this patch is 476338 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
diff --git a/pkgs/servers/gotify/package.json b/pkgs/servers/gotify/package.json
diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
diff --git a/pkgs/servers/gotify/update-yarn-deps.sh b/pkgs/servers/gotify/update-yarn-deps.sh
diff --git a/pkgs/servers/gotify/yarndeps.nix b/pkgs/servers/gotify/yarndeps.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a66e5106fd07bbf1d240dec02d9e50da153fe983.patch
