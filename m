From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testresources: 2.1.2 -> 2.2.0
Date: Sat, 26 Dec 2026 01:59:51 +0000
Message-ID: <607471.patch.7fc9b1ed4320@nixpkgs.nixlore.dev>
In-Reply-To: <607471@nixpkgs.nixlore.dev>
References: <607471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607471/commits/7fc9b1ed43205f60ebf7e6fc75265f702236437f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testresources/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testresources/default.nix b/pkgs/development/python-modules/testresources/default.nix
index e4dbdb0b8ad1..a1e628ca34df 100644
--- a/pkgs/development/python-modules/testresources/default.nix
+++ b/pkgs/development/python-modules/testresources/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "testresources";
-  version = "2.1.2";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "testing-cabal";
     repo = "testresources";
     tag = finalAttrs.version;
-    hash = "sha256-CLo0b0V1fXQQFHDn/rYAmZy4ifzMEnFv26opmvn6TdQ=";
+    hash = "sha256-NAcp1m89qMlL7QIKtEmNiX4TE1F0t2M8+bf1OtJJYKg=";
   };
 
   build-system = [
