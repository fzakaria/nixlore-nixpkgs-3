From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] cosmic-edit: remove unused dependencies
Date: Mon, 14 Dec 2026 17:54:35 +0000
Message-ID: <602412.patch.482a94133e14@nixpkgs.nixlore.dev>
In-Reply-To: <602412@nixpkgs.nixlore.dev>
References: <602412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602412/commits/482a94133e14cf355dd3e5c7d0b4ec2673928dd5
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-edit/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-edit/package.nix b/pkgs/by-name/co/cosmic-edit/package.nix
index 9d0916e0e1ca..1c44574ad02d 100644
--- a/pkgs/by-name/co/cosmic-edit/package.nix
+++ b/pkgs/by-name/co/cosmic-edit/package.nix
@@ -7,9 +7,6 @@
   just,
   pkg-config,
   glib,
-  libinput,
-  fontconfig,
-  freetype,
   oniguruma,
   zstd,
   nixosTests,
@@ -50,9 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     glib
-    libinput
-    fontconfig
-    freetype
     oniguruma
     zstd
   ];
