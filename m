From: "Quinn Heyman" <quinn@emo.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] safe-chain: 1.5.30 -> 1.5.32
Date: Fri, 01 Jan 2027 23:22:29 +0000
Message-ID: <610352.patch.e2ce44e138c7@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/e2ce44e138c70b081526e99cbcd7255ae11de912
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Quinn Heyman <quinn@emo.gay>
---
 pkgs/by-name/sa/safe-chain/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/safe-chain/package.nix b/pkgs/by-name/sa/safe-chain/package.nix
index 1fbcadfd342c..7576a9eab902 100644
--- a/pkgs/by-name/sa/safe-chain/package.nix
+++ b/pkgs/by-name/sa/safe-chain/package.nix
@@ -5,7 +5,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "safe-chain";
-  version = "1.5.30";
+  version = "1.5.32";
 
   __structuredAttrs = true;
 
@@ -13,7 +13,7 @@ buildNpmPackage (finalAttrs: {
     owner = "AikidoSec";
     repo = "safe-chain";
     tag = finalAttrs.version;
-    hash = "sha256-HMVnsRXZC6r+2OAbVyuQ4Ux2cKEzoZgvwMRdXhr0dLE=";
+    hash = "sha256-ISSFDIQt55PG2hDxA2QvOxiaUTzoHFBbA0CDAZz0tCA=";
   };
 
   postPatch = ''
