From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shopify-spy: 0.7.0 -> 0.8.1
Date: Tue, 15 Dec 2026 05:41:33 +0000
Message-ID: <602641.patch.2a3b9c8d1779@nixpkgs.nixlore.dev>
In-Reply-To: <602641@nixpkgs.nixlore.dev>
References: <602641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602641/commits/2a3b9c8d1779a54a5d8767bef9a1def2b865d99f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shopify-spy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shopify-spy/default.nix b/pkgs/development/python-modules/shopify-spy/default.nix
index d182e6790e1d..7874034b5272 100644
--- a/pkgs/development/python-modules/shopify-spy/default.nix
+++ b/pkgs/development/python-modules/shopify-spy/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shopify-spy";
-  version = "0.7.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndgigliotti";
     repo = "shopify-spy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ss3BaX0cPP50BK4oEWqRAj0fIIQEYlm9CzIyeRqOk+g=";
+    hash = "sha256-Y7gyV46q/Ft7TXAfam0Xrx8WOeUGwG6jHkxiDSGuEEI=";
   };
 
   build-system = [ hatchling ];
