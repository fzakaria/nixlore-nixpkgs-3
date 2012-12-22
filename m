From: "Arseniy Alekseyev" <rotsor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fixed hash for the bloomfilter Haskell package
Date: Sat, 22 Dec 2012 18:45:22 +0000
Message-ID: <225.patch.05d698fe7af6@nixpkgs.nixlore.dev>
In-Reply-To: <225@nixpkgs.nixlore.dev>
References: <225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225/commits/05d698fe7af6efdee969058deddae342184f2c00
X-GitHub-Login: Rotsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the reason, see https://github.com/haskell/cabal/issues/1017#issuecomment-8097073.
---
 pkgs/development/libraries/haskell/bloomfilter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/bloomfilter/default.nix b/pkgs/development/libraries/haskell/bloomfilter/default.nix
index 2545c3f4f407..7c8c2d348498 100644
--- a/pkgs/development/libraries/haskell/bloomfilter/default.nix
+++ b/pkgs/development/libraries/haskell/bloomfilter/default.nix
@@ -3,7 +3,7 @@
 cabal.mkDerivation (self: {
   pname = "bloomfilter";
   version = "1.2.6.10";
-  sha256 = "1z2jc7588fkv42dxf0dxsrgk5pmj3xapshy1vyfwipp1q6y20x4j";
+  sha256 = "162vp9riwf5q2l1hnw3g157fpwnw185fk41hkgyf8qaavcrz6slv";
   buildDepends = [ deepseq ];
   meta = {
     homepage = "https://github.com/bos/bloomfilter";
