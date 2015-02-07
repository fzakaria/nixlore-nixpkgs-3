From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] haskell-higher-leveldb: version bump
Date: Sat, 07 Feb 2015 19:30:08 +0000
Message-ID: <6220.patch.a964403dae8d@nixpkgs.nixlore.dev>
In-Reply-To: <6220@nixpkgs.nixlore.dev>
References: <6220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6220/commits/a964403dae8de0e6098d6012c847294061526a20
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure
---
 pkgs/development/libraries/haskell/higher-leveldb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/higher-leveldb/default.nix b/pkgs/development/libraries/haskell/higher-leveldb/default.nix
index 07afeea6a928..a25a37741d39 100644
--- a/pkgs/development/libraries/haskell/higher-leveldb/default.nix
+++ b/pkgs/development/libraries/haskell/higher-leveldb/default.nix
@@ -6,8 +6,8 @@
 
 cabal.mkDerivation (self: {
   pname = "higher-leveldb";
-  version = "0.2.0.0";
-  sha256 = "1al8l96ysmcjx3g93ryfr939jqhjqk8g5bvww5gj9mx6pdkqrcm3";
+  version = "0.2.1.0";
+  sha256 = "13bwh9jg7smh8vwgrih79ivi073690l9nn478r5m0w64gbkvdm5p";
   buildDepends = [
     cereal dataDefault leveldbHaskell liftedBase monadControl mtl
     resourcet transformers transformersBase
