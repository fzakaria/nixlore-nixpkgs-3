From: "Quinn Heyman" <quinn@emo.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] safe-chain: 1.5.30 -> 1.5.32
Date: Mon, 21 Dec 2026 16:39:51 +0000
Message-ID: <605611.patch.e2ce44e138c7@nixpkgs.nixlore.dev>
In-Reply-To: <605611@nixpkgs.nixlore.dev>
References: <605611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605611/commits/e2ce44e138c70b081526e99cbcd7255ae11de912
X-GitHub-Login: quinnputer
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
