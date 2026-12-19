From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duperemove: remove unused libgcrypt
Date: Sat, 19 Dec 2026 09:28:00 +0000
Message-ID: <604578.patch.510df0e09790@nixpkgs.nixlore.dev>
In-Reply-To: <604578@nixpkgs.nixlore.dev>
References: <604578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604578/commits/510df0e097907a8b08c3e9b1f8d82246f4f94230
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duperemove/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/du/duperemove/package.nix b/pkgs/by-name/du/duperemove/package.nix
index ff9b2b7623c6..8bbaf4f9ab89 100644
--- a/pkgs/by-name/du/duperemove/package.nix
+++ b/pkgs/by-name/du/duperemove/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   libbsd,
-  libgcrypt,
   xxhash,
   pkg-config,
   glib,
@@ -42,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libbsd
-    libgcrypt
     glib
     linuxHeaders
     sqlite
