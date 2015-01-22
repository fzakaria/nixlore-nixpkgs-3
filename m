From: "Aaron Levin" <vilevin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump jwt version to 0.5.3
Date: Thu, 22 Jan 2015 20:48:20 +0000
Message-ID: <5906.patch.b2dbe7fc1081@nixpkgs.nixlore.dev>
In-Reply-To: <5906@nixpkgs.nixlore.dev>
References: <5906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5906/commits/b2dbe7fc1081622e2936eba968f9ba5409b3b05d
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been some critical improvements since 0.5.0.
---
 pkgs/development/libraries/haskell/jwt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/jwt/default.nix b/pkgs/development/libraries/haskell/jwt/default.nix
index 400bd6c9e9d8..90125ff7a008 100644
--- a/pkgs/development/libraries/haskell/jwt/default.nix
+++ b/pkgs/development/libraries/haskell/jwt/default.nix
@@ -8,8 +8,8 @@
 
 cabal.mkDerivation (self: {
   pname = "jwt";
-  version = "0.5.0";
-  sha256 = "0445biw5rj4plbz4nbmzrn446dfsjnggzrrcn1m292g3dqp6gzgh";
+  version = "0.5.3";
+  sha256 = "1225fa53gghfpgwhr4x269a6kygfj39fh2qdapdi9mrrvlg302i4";
   buildDepends = [
     aeson base64Bytestring cryptohash dataDefault httpTypes network
     networkUri scientific semigroups text time unorderedContainers
