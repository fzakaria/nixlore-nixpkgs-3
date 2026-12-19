From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duperemove: remove unused libgcrypt
Date: Sat, 19 Dec 2026 09:27:59 +0000
Message-ID: <604578.patch.de8c194cb626@nixpkgs.nixlore.dev>
In-Reply-To: <604578@nixpkgs.nixlore.dev>
References: <604578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604578/commits/de8c194cb626ef961b705b490f44459e7d5be56a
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
