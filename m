From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2026-12-15 -> 0-unstable-2026-12-26
Date: Mon, 28 Dec 2026 01:47:01 +0000
Message-ID: <608297.patch.a1f65418cdf9@nixpkgs.nixlore.dev>
In-Reply-To: <608297@nixpkgs.nixlore.dev>
References: <608297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608297/commits/a1f65418cdf9ee64efee99ea932c0d8f2edebdcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
index bb75267fe085..d6a5937a8053 100644
--- a/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2026-12-15";
+  version = "0-unstable-2026-12-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "f30deb2592dddd46f71347bc3d25f9545d591189";
-    hash = "sha256-2Qb1yyegins5FEPGihMeLmvrh+dD5cZ4n0KRgAjeduU=";
+    rev = "a28c11eaa79e4a25cc7d593d1af1c4c96d698007";
+    hash = "sha256-LDEWove5SkgwUIjnqiwVOXI0vaAlvygorKEn9O3iQVE=";
     fetchSubmodules = true;
   };
 
