From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] libretro-database: 1.22.1-unstable-2026-09-27 -> 1.22.1-unstable-2026-12-28
Date: Thu, 05 Nov 2026 21:30:34 +0000
Message-ID: <583792.patch.1cf35775af08@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/1cf35775af08d7490615553fe79ea19288e1eebd
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretro-database/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretro-database/package.nix b/pkgs/by-name/li/libretro-database/package.nix
index 7dd90a2fb275..0d18631b7ab8 100644
--- a/pkgs/by-name/li/libretro-database/package.nix
+++ b/pkgs/by-name/li/libretro-database/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "libretro-database";
-  version = "1.22.1-unstable-2026-09-27";
+  version = "1.22.1-unstable-2026-12-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-database";
-    rev = "d5bae90b22018ce3c9c5a8eff4141a4768c8dd5f";
-    hash = "sha256-acbQgw3G5RwVzEGll82//dKA4pP/47R2kIJ4Ty4p/ME=";
+    rev = "ebd053693daaf0b355afad39ef9a0d4d0c892f2f";
+    hash = "sha256-d8yk20dNFkum7lir0y6czg4Qb+9xWKjv4ZGLoMjySqU=";
   };
 
   strictDeps = true;
