From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] naev: use libunibreak_7
Date: Wed, 11 Nov 2026 14:39:12 +0000
Message-ID: <586752.patch.5a64471e9adc@nixpkgs.nixlore.dev>
In-Reply-To: <586752@nixpkgs.nixlore.dev>
References: <586752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586752/commits/5a64471e9adca0dc27f2197d6ecad415345120ff
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/naev/package.nix b/pkgs/by-name/na/naev/package.nix
index efe70d6916ec..88e45fe2ca38 100644
--- a/pkgs/by-name/na/naev/package.nix
+++ b/pkgs/by-name/na/naev/package.nix
@@ -13,7 +13,7 @@
   glpk,
   intltool,
   libpng,
-  libunibreak,
+  libunibreak_7,
   libvorbis,
   libwebp,
   libxml2,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     glpk
     libpng
-    libunibreak
+    libunibreak_7
     libvorbis
     libwebp
     libxml2
