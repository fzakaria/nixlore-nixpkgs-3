From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gassist-text: 0.1.0 -> 0.2.1
Date: Wed, 16 Dec 2026 21:55:42 +0000
Message-ID: <603424.patch.c12b7fc6ca0e@nixpkgs.nixlore.dev>
In-Reply-To: <603424@nixpkgs.nixlore.dev>
References: <603424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603424/commits/c12b7fc6ca0e4956cb822edb4fa6842116e90452
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gassist-text/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gassist-text/default.nix b/pkgs/development/python-modules/gassist-text/default.nix
index 4f5910c49ea1..9ba7ca99938b 100644
--- a/pkgs/development/python-modules/gassist-text/default.nix
+++ b/pkgs/development/python-modules/gassist-text/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gassist-text";
-  version = "0.1.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "gassist_text";
     tag = finalAttrs.version;
-    hash = "sha256-KrlStBYsE8PwAH7C7WzLezLffBFcmj/1cA0YJq/hkkU=";
+    hash = "sha256-3GMa9x12URcfDuPOZdUn/Zwali4AoG+t6ifSHHFwJnQ=";
   };
 
   __darwinAllowLocalNetworking = true;
