From: "Simon Hengel" <sol@typeful.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update haskell-hspec2 to version 0.3.4
Date: Sun, 15 Jun 2014 00:47:51 +0000
Message-ID: <2942.patch.d2eaca9c8025@nixpkgs.nixlore.dev>
In-Reply-To: <2942@nixpkgs.nixlore.dev>
References: <2942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2942/commits/d2eaca9c802578f85791bd8233b10aa1bf0f61fa
X-GitHub-Login: sol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/hspec2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/hspec2/default.nix b/pkgs/development/libraries/haskell/hspec2/default.nix
index 88ecd25ce016..144e327b1798 100644
--- a/pkgs/development/libraries/haskell/hspec2/default.nix
+++ b/pkgs/development/libraries/haskell/hspec2/default.nix
@@ -5,8 +5,8 @@
 
 cabal.mkDerivation (self: {
   pname = "hspec2";
-  version = "0.3.3";
-  sha256 = "0rza34smm30h6jfdb4f4is45j5bp59nq8bn34l1bmv3aiw9kjbmz";
+  version = "0.3.4";
+  sha256 = "0vs5y1cqprixmmjdk3sdrig9gr1k63nvn4c91b3z66jj39rdxl21";
   isLibrary = true;
   isExecutable = true;
   buildDepends = [
