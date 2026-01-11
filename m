From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.python-gvm: 27.11.0 -> 27.12.0
Date: Sun, 11 Jan 2026 05:18:23 +0000
Message-ID: <478929.patch.7be8d5014e73@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/7be8d5014e73e29e20258a4d81c94422d3fcfabb
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-gvm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-gvm/default.nix b/pkgs/development/python-modules/python-gvm/default.nix
index 1501b82d11fd..a045bbd5538c 100644
--- a/pkgs/development/python-modules/python-gvm/default.nix
+++ b/pkgs/development/python-modules/python-gvm/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-gvm";
-  version = "27.11.0";
+  version = "27.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "python-gvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mv53dudLa9yAIQ452xqyjpo4Mql+zppLTzVMM/oEXQo=";
+    hash = "sha256-jNKFaR+v42zcfZLVOY2/EjnPJwFRyrFmOldNO0Al+GI=";
   };
 
   pythonRelaxDeps = [ "defusedxml" ];
