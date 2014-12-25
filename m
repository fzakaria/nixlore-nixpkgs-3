From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/68] Update ghcjs
Date: Thu, 25 Dec 2014 03:06:00 +0000
Message-ID: <5463.patch.9182824c6a6e@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/9182824c6a6eae356c6b514994fc170407ee925d
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs/0.1.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghcjs/0.1.0.nix b/pkgs/development/compilers/ghcjs/0.1.0.nix
index f89cae50c169..2c5d950b5f51 100644
--- a/pkgs/development/compilers/ghcjs/0.1.0.nix
+++ b/pkgs/development/compilers/ghcjs/0.1.0.nix
@@ -14,8 +14,8 @@ cabal.mkDerivation (self: rec {
   version = "0.1.0";
   src = fetchgit {
     url = git://github.com/ghcjs/ghcjs.git;
-    rev = "c0b8ebb3e2608fdd8dc3b74b55f281b5c24be8e1";
-    sha256 = "442ebdfd426ec98a431735f72ec00c7dde54ae1f0c78dd593d33077ffdb1e2a2";
+    rev = "5c2d279982466e076223fcbe1e1096e22956e5a9";
+    sha256 = "0bc37b4e8bd039208a126fea39850c99459265cb273ac7237939cdbaee6ef71f";
   };
   bootSrc = fetchgit {
     url = git://github.com/ghcjs/ghcjs-boot.git;
