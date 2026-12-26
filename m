From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-mscgen: 0.6-unstable-2025-03-08 -> 0.6
Date: Sat, 26 Dec 2026 14:02:13 +0000
Message-ID: <607649.patch.6bc9b3dcf2ed@nixpkgs.nixlore.dev>
In-Reply-To: <607649@nixpkgs.nixlore.dev>
References: <607649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607649/commits/6bc9b3dcf2ed3e9b55eeb94d5536dbbf301f3df2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sphinxcontrib-mscgen/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
index 83dd0703e6e1..6167fa5b2a24 100644
--- a/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-mscgen/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinxcontrib-mscgen";
-  version = "0.6-unstable-2025-03-08";
+  version = "0.6";
   pyproject = true;
 
   src = fetchPypi {
