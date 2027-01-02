From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioecosmart: 0.1.0 -> 0.2.0
Date: Sat, 02 Jan 2027 13:41:11 +0000
Message-ID: <610571.patch.ccbf6c71e961@nixpkgs.nixlore.dev>
In-Reply-To: <610571@nixpkgs.nixlore.dev>
References: <610571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610571/commits/ccbf6c71e961ada26c4ac33735dde7c41bceca95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioecosmart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioecosmart/default.nix b/pkgs/development/python-modules/aioecosmart/default.nix
index 696ab1551a5e..60a8b5c6fc8a 100644
--- a/pkgs/development/python-modules/aioecosmart/default.nix
+++ b/pkgs/development/python-modules/aioecosmart/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioecosmart";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "ecosmart-nz";
     repo = "aioecosmart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i0n12WQslieCKBdPQxeRPctkSdLMjeJ63yIeRbshhQA=";
+    hash = "sha256-m5eTAchdGwSUpRay5ENbICH3+HHmZxvXXT+Xc/sVku0=";
   };
 
   build-system = [ hatchling ];
