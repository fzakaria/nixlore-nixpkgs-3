From: "Julian K. Arni" <jkarni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade servant-server to 0.2.3.
Date: Mon, 26 Jan 2015 01:57:01 +0000
Message-ID: <5968.patch.d02d76e3f0de@nixpkgs.nixlore.dev>
In-Reply-To: <5968@nixpkgs.nixlore.dev>
References: <5968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5968/commits/d02d76e3f0de10c29baac909721fab0cf0953338
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/servant-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/servant-server/default.nix b/pkgs/development/libraries/haskell/servant-server/default.nix
index 7776af8036d1..8c3ce56d4128 100644
--- a/pkgs/development/libraries/haskell/servant-server/default.nix
+++ b/pkgs/development/libraries/haskell/servant-server/default.nix
@@ -8,8 +8,8 @@
 
 cabal.mkDerivation (self: {
   pname = "servant-server";
-  version = "0.2.1";
-  sha256 = "1b2aqxnn9nf5qabbl8k9kq9b2mpn591j9jpjy33sis7ni469bayj";
+  version = "0.2.3";
+  sha256 = "0n4r145jd1g07g0a1mhbc7s61h6cbbvjvhzwngff756iky7fkcb9";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
