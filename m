From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: 2.14.0 -> 2.14.1
Date: Wed, 16 Dec 2026 15:22:10 +0000
Message-ID: <603235.patch.f5860dc67a52@nixpkgs.nixlore.dev>
In-Reply-To: <603235@nixpkgs.nixlore.dev>
References: <603235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603235/commits/f5860dc67a524b7c2d2610aa9f7607c5d3caebb3
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://lists.sr.ht/~herrhotzenplotz/gcli-announce/%3CayKnvzKvVOYcMPDB@triton.lab.herrhotzenplotz.de%3E
---
 pkgs/by-name/gc/gcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
index 452455aa0a9f..1e285fb20c68 100644
--- a/pkgs/by-name/gc/gcli/package.nix
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcli";
-  version = "2.14.0";
+  version = "2.14.1";
 
   src = fetchFromSourcehut {
     owner = "~herrhotzenplotz";
     repo = "gcli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cmhoVABA0WLUQALi1ILy+heY4hKF+6uTVdZIFz3EZas=";
+    hash = "sha256-DxS04ZYviZT5XsXzF1/6XN+4p2Ekfoe0HyxlYAGVVY4=";
   };
 
   nativeBuildInputs = [
