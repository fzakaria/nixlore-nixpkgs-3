From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] radsecproxy: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:51 +0000
Message-ID: <601400.patch.3d21daff8406@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/3d21daff84065743f961ab3b61c9a75cea8e8e33
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151951.odkV0XrlItb1KRitrzsVFnazlk6qFyqKEGwl0j3R-OI@z>

---
 pkgs/by-name/ra/radsecproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radsecproxy/package.nix b/pkgs/by-name/ra/radsecproxy/package.nix
index e1d29c798c47..4642fde1b90f 100644
--- a/pkgs/by-name/ra/radsecproxy/package.nix
+++ b/pkgs/by-name/ra/radsecproxy/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   openssl,
   autoreconfHook,
-  nettle,
+  nettle_4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     openssl
-    nettle
+    nettle_4
   ];
 
   configureFlags = [
