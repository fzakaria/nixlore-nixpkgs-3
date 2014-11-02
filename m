From: "Shaun Sharples" <shaun.sharples@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghc-mod 5.2.1.0 - Fix #387, Pattern match failure in GhcPkg
Date: Sun, 02 Nov 2014 21:26:57 +0000
Message-ID: <4793.patch.c6509e975e29@nixpkgs.nixlore.dev>
In-Reply-To: <4793@nixpkgs.nixlore.dev>
References: <4793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4793/commits/c6509e975e29e53533e8c6b6103457fa7131bc25
X-GitHub-Login: bflyblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/ghc-mod/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/ghc-mod/default.nix b/pkgs/development/libraries/haskell/ghc-mod/default.nix
index 24f3e45b488f..e90bfdf035de 100644
--- a/pkgs/development/libraries/haskell/ghc-mod/default.nix
+++ b/pkgs/development/libraries/haskell/ghc-mod/default.nix
@@ -9,8 +9,8 @@
 
 cabal.mkDerivation (self: {
   pname = "ghc-mod";
-  version = "5.2.0.0";
-  sha256 = "1zwdr3zlnc8d49d6jrvj2yrfnamp1120gffzd6vfxqgvapk71vfk";
+  version = "5.2.1.0";
+  sha256 = "09858zn4xxgppaqb9ykxisnsd6crrv0671ms7l0hqi37scbf95bj";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
