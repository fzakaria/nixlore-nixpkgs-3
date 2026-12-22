From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2002: 0-unstable-2026-09-21 -> 0-unstable-2026-12-13
Date: Tue, 22 Dec 2026 05:44:05 +0000
Message-ID: <605864.patch.c6e2487ef233@nixpkgs.nixlore.dev>
In-Reply-To: <605864@nixpkgs.nixlore.dev>
References: <605864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605864/commits/c6e2487ef2337ab57d7da91da2c7c1d47452b679
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix
index 23b5124b9f47..5ffe78f33161 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x2002.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x2002";
-  version = "0-unstable-2026-09-21";
+  version = "0-unstable-2026-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2002";
-    rev = "6ffbf9ef4f0063e1f1b78a40d10c50fc52f2524c";
-    hash = "sha256-n+d98dLgfaGZ3XT7as/H5n8Qs5StfafYzH9BDKbw49M=";
+    rev = "42779d0fae5da7cb66a5fef21f504a079078d91a";
+    hash = "sha256-BRkuF3C4FyXJKNVi4Gpag+lSBaeTADoMu5ZGLsB/68Y=";
   };
 
   makefile = "Makefile";
