From: "Nikita Karetnikov" <nikita@karetnikov.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskell-persistent: update to version 2.1.1.4
Date: Tue, 27 Jan 2015 23:04:37 +0000
Message-ID: <6009.patch.559a7c8f38fd@nixpkgs.nixlore.dev>
In-Reply-To: <6009@nixpkgs.nixlore.dev>
References: <6009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6009/commits/559a7c8f38fdc100195a8aaf210306d22bb2ccb0
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/persistent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/persistent/default.nix b/pkgs/development/libraries/haskell/persistent/default.nix
index 21c49c457f90..9775f510d425 100644
--- a/pkgs/development/libraries/haskell/persistent/default.nix
+++ b/pkgs/development/libraries/haskell/persistent/default.nix
@@ -9,8 +9,8 @@
 
 cabal.mkDerivation (self: {
   pname = "persistent";
-  version = "2.1.1";
-  sha256 = "0wmvjizz0zx5i9q5sh8hvsks14q6if4s0dnk63f9mw03jb8jpdd1";
+  version = "2.1.1.4";
+  sha256 = "0nknyrxh28i4cf50fj6mclgd4qnrqsby1w1bzj8jmg8snbyp69d2";
   buildDepends = [
     aeson attoparsec base64Bytestring blazeHtml blazeMarkup conduit
     exceptions fastLogger liftedBase monadControl monadLogger mtl
