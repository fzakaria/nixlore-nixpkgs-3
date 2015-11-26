From: "John Ericson" <Ericson2314@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs: bump version number to 0.2.0
Date: Thu, 26 Nov 2015 00:36:35 +0000
Message-ID: <11270.patch.a122a7f65a61@nixpkgs.nixlore.dev>
In-Reply-To: <11270@nixpkgs.nixlore.dev>
References: <11270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11270/commits/a122a7f65a616ea62af460e3effe4389f19a3131
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually should have been this for a while.
---
 pkgs/development/compilers/ghcjs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghcjs/default.nix b/pkgs/development/compilers/ghcjs/default.nix
index 3fecf26e832f..5ddfdc419179 100644
--- a/pkgs/development/compilers/ghcjs/default.nix
+++ b/pkgs/development/compilers/ghcjs/default.nix
@@ -40,7 +40,7 @@
 , ghcjsBoot ? import ./ghcjs-boot.nix { inherit fetchgit; }
 , shims ? import ./shims.nix { inherit fetchFromGitHub; }
 }:
-let version = "0.1.0"; in
+let version = "0.2.0"; in
 mkDerivation (rec {
   pname = "ghcjs";
   inherit version;
