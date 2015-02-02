From: "Ryan Desfosses" <ryan@desfo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: updated yi-language to 0.1.1.0
Date: Mon, 02 Feb 2015 16:12:22 +0000
Message-ID: <6103.patch.527be8647a52@nixpkgs.nixlore.dev>
In-Reply-To: <6103@nixpkgs.nixlore.dev>
References: <6103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6103/commits/527be8647a5208b3eeccce1d4bf0e7e8849a17a9
X-GitHub-Login: rdesfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/yi-language/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/yi-language/default.nix b/pkgs/development/libraries/haskell/yi-language/default.nix
index d7a6a688d30e..ec5070cac995 100644
--- a/pkgs/development/libraries/haskell/yi-language/default.nix
+++ b/pkgs/development/libraries/haskell/yi-language/default.nix
@@ -7,8 +7,8 @@
 
 cabal.mkDerivation (self: {
   pname = "yi-language";
-  version = "0.1.0.8";
-  sha256 = "1lzn1yswrh72lqvc5xcna2xjv5zs3x1mzc1ijkqjl84nvqcabj60";
+  version = "0.1.1.0";
+  sha256 = "1gsh0njslncfh0r5wg1rq9w4f03ixkk5grd9zigkspsndhij7379";
   buildDepends = [
     binary dataDefault derive hashable lens ooPrototypes pointedlist
     regexBase regexTdfa transformersBase unorderedContainers
