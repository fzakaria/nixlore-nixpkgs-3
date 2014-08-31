From: "Dmitry Malikov" <malikov.d.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-directory-layout: 0.7.4 -> 0.7.4.1, doCheck = true
Date: Sun, 31 Aug 2014 17:48:38 +0000
Message-ID: <3906.patch.7c40939c3a15@nixpkgs.nixlore.dev>
In-Reply-To: <3906@nixpkgs.nixlore.dev>
References: <3906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3906/commits/7c40939c3a15180926ae6d8be060c9adc5ef405d
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/directory-layout/default.nix           | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/haskell/directory-layout/default.nix b/pkgs/development/libraries/haskell/directory-layout/default.nix
index 44f5a7635f6a..610b1a5ec63e 100644
--- a/pkgs/development/libraries/haskell/directory-layout/default.nix
+++ b/pkgs/development/libraries/haskell/directory-layout/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "directory-layout";
-  version = "0.7.4";
-  sha256 = "1nrbv9mzl817d6c494sxd4jg15winpp9624n84av9vdxb8x1n14d";
+  version = "0.7.4.1";
+  sha256 = "0hj7dfv5i2s1dk0rws2fg84crpxz1kgvrq68f373a6hwkbfhv89b";
   buildDepends = [
     commandQq filepath free hspec lens semigroups text transformers
     unorderedContainers
@@ -21,5 +21,4 @@ cabal.mkDerivation (self: {
     license = self.stdenv.lib.licenses.bsd3;
     platforms = self.ghc.meta.platforms;
   };
-  doCheck = false; # issue https://github.com/supki/directory-layout/issues/8
 })
