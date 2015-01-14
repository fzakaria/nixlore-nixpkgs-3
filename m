From: "Ben Ford" <ben@perurbis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Haskell: Bump 'mvc' to 1.0.3
Date: Wed, 14 Jan 2015 08:29:02 +0000
Message-ID: <5762.patch.5ff81fd0ae86@nixpkgs.nixlore.dev>
In-Reply-To: <5762@nixpkgs.nixlore.dev>
References: <5762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5762/commits/5ff81fd0ae8632a64d336ad7ec2c8ca9dd9bf0e8
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/mvc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/mvc/default.nix b/pkgs/development/libraries/haskell/mvc/default.nix
index 5373062a6daa..0068beb9bc37 100644
--- a/pkgs/development/libraries/haskell/mvc/default.nix
+++ b/pkgs/development/libraries/haskell/mvc/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "mvc";
-  version = "1.0.2";
-  sha256 = "1hah38hzy0d12b3vk7m6wfzx6hbm79zl4a9mx8bk9825c0g9qy0z";
+  version = "1.0.3";
+  sha256 = "1b1342qxyn2jxb3a5c9bp6ai7iwhbjxgfpbh2kjm7v75444lx78g";
   buildDepends = [
     async contravariant managed mmorph pipes pipesConcurrency
     transformers
