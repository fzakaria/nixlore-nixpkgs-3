From: "Simon Hengel" <sol@typeful.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update haskell-http-kit to version 0.2.2
Date: Tue, 29 Apr 2014 12:28:02 +0000
Message-ID: <2444.patch.6cb6694f8b88@nixpkgs.nixlore.dev>
In-Reply-To: <2444@nixpkgs.nixlore.dev>
References: <2444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2444/commits/6cb6694f8b8832a04107e4731b2df3f3e9fbf58a
X-GitHub-Login: sol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/http-kit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/haskell/http-kit/default.nix b/pkgs/development/libraries/haskell/http-kit/default.nix
index f4dcdc204bef..5e25f44057f0 100644
--- a/pkgs/development/libraries/haskell/http-kit/default.nix
+++ b/pkgs/development/libraries/haskell/http-kit/default.nix
@@ -4,8 +4,8 @@
 
 cabal.mkDerivation (self: {
   pname = "http-kit";
-  version = "0.2.1";
-  sha256 = "1x3wqjbgs605wrl2dgvszdkvpkfrin4j9azkaa57hza6bgwpidra";
+  version = "0.2.2";
+  sha256 = "09pq3wzcg8piil6bcp713dfscrfald155456dfir9dljviamhvsv";
   buildDepends = [ caseInsensitive httpTypes ];
   testDepends = [ hspec httpTypes QuickCheck quickcheckInstances ];
   meta = {
