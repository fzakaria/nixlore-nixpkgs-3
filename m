From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-12-05 -> 0-unstable-2026-12-15
Date: Wed, 16 Dec 2026 00:45:20 +0000
Message-ID: <603013.patch.aaef7d464d06@nixpkgs.nixlore.dev>
In-Reply-To: <603013@nixpkgs.nixlore.dev>
References: <603013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603013/commits/aaef7d464d068f721afa8dcbc97f2315b91eb461
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index 25e54fe979c8..bb75267fe085 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-12-05";
+  version = "0-unstable-2026-12-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "7c3551653b8907622fee090a87e3d29c3e8642dc";
-    hash = "sha256-lV0PuMzrgaAC/91hXix7uCa+ccb0o2DyQ8C/hLsRo5A=";
+    rev = "f30deb2592dddd46f71347bc3d25f9545d591189";
+    hash = "sha256-2Qb1yyegins5FEPGihMeLmvrh+dD5cZ4n0KRgAjeduU=";
     fetchSubmodules = true;
   };
 
