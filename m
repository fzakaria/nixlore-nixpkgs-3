From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/73] feat: rewrite cinnamon-control-center package
Date: Tue, 26 Nov 2019 03:10:33 +0000
Message-ID: <74242.patch.e1b2e964b938@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/e1b2e964b938a9a05d0eb228e9b6af92e061bf01
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cinnamon-old/cinnamon-control-center.nix  |   41 -
 pkgs/desktops/cinnamon-old/region.patch       | 5314 -----------------
 .../cinnamon-control-center/default.nix       |   38 +
 .../cinnamon-control-center/region.patch      | 5314 +++++++++++++++++
 pkgs/desktops/cinnamon/default.nix            |    1 +
 5 files changed, 5353 insertions(+), 5355 deletions(-)
 delete mode 100644 pkgs/desktops/cinnamon-old/cinnamon-control-center.nix
 delete mode 100644 pkgs/desktops/cinnamon-old/region.patch
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
 create mode 100644 pkgs/desktops/cinnamon/cinnamon-control-center/region.patch

[nixlore: this patch is 411761 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/cinnamon-old/cinnamon-control-center.nix b/pkgs/desktops/cinnamon-old/cinnamon-control-center.nix
diff --git a/pkgs/desktops/cinnamon-old/region.patch b/pkgs/desktops/cinnamon-old/region.patch
diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/region.patch b/pkgs/desktops/cinnamon/cinnamon-control-center/region.patch
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e1b2e964b938a9a05d0eb228e9b6af92e061bf01.patch
