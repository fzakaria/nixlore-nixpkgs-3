From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] coolreader: use libunibreak_7
Date: Wed, 11 Nov 2026 14:39:11 +0000
Message-ID: <586752.patch.8eb87dc2e90a@nixpkgs.nixlore.dev>
In-Reply-To: <586752@nixpkgs.nixlore.dev>
References: <586752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586752/commits/8eb87dc2e90a288a49998fe63ae569897ffafff8
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coolreader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coolreader/package.nix b/pkgs/by-name/co/coolreader/package.nix
index 8b15cb75533c..34d8cdac3485 100644
--- a/pkgs/by-name/co/coolreader/package.nix
+++ b/pkgs/by-name/co/coolreader/package.nix
@@ -6,7 +6,7 @@
   lib,
   qt5,
   fribidi,
-  libunibreak,
+  libunibreak_7,
   zstd,
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     qt5.qttools
     fribidi
-    libunibreak
+    libunibreak_7
     zstd
   ];
 
