From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] crengine-ng: use libunibreak_7
Date: Wed, 11 Nov 2026 14:39:10 +0000
Message-ID: <586752.patch.e3f87b7b9e0b@nixpkgs.nixlore.dev>
In-Reply-To: <586752@nixpkgs.nixlore.dev>
References: <586752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586752/commits/e3f87b7b9e0b267237eb98396cb0734d64799a40
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crengine-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/crengine-ng/package.nix b/pkgs/by-name/cr/crengine-ng/package.nix
index d2f785ddf280..27c82f71cde6 100644
--- a/pkgs/by-name/cr/crengine-ng/package.nix
+++ b/pkgs/by-name/cr/crengine-ng/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   fribidi,
-  libunibreak,
+  libunibreak_7,
   freetype,
   fontconfig,
   harfbuzz,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fribidi
-    libunibreak
+    libunibreak_7
     freetype
     fontconfig
     harfbuzz
