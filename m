From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] banana-accounting: remove unused libgcrypt
Date: Fri, 18 Dec 2026 20:41:38 +0000
Message-ID: <604393.patch.c5913adabe17@nixpkgs.nixlore.dev>
In-Reply-To: <604393@nixpkgs.nixlore.dev>
References: <604393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604393/commits/c5913adabe17e0c7d608f50c08b3e55fd4234b2c
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/banana-accounting/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ba/banana-accounting/package.nix b/pkgs/by-name/ba/banana-accounting/package.nix
index bbdf31e2a98a..1390a9104767 100644
--- a/pkgs/by-name/ba/banana-accounting/package.nix
+++ b/pkgs/by-name/ba/banana-accounting/package.nix
@@ -10,7 +10,6 @@
   gtk3,
   libGL,
   libx11,
-  libgcrypt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
     libGL
     libx11
-    libgcrypt
   ];
 
   dontConfigure = true;
