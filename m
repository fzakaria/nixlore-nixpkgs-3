From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/81] strata-cli: 0.2.31 -> 0.2.40
Date: Sat, 26 Dec 2026 17:02:21 +0000
Message-ID: <607698.patch.802d570f2cfd@nixpkgs.nixlore.dev>
In-Reply-To: <607698@nixpkgs.nixlore.dev>
References: <607698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607698/commits/802d570f2cfd3e04d8e6c76dff2884a192cbf78a
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strata-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/strata-cli/package.nix b/pkgs/by-name/st/strata-cli/package.nix
index 1015d8cb1fb3..28622a4d6575 100644
--- a/pkgs/by-name/st/strata-cli/package.nix
+++ b/pkgs/by-name/st/strata-cli/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "strata-cli";
-  version = "0.2.31";
+  version = "0.2.40";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Niko1221";
     repo = "Strata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9XWH0Hj7WRucXzm3M3JuyCMvqMCgtbUNTCkvkLPzrWY=";
+    hash = "sha256-8lhTrnf6jbnPrZYgoqADxSPjS8g3driffUm0sJe1dJg=";
   };
 
   dependencies = with python3Packages; [
