From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] python3Packages.hf-xet: 1.8.0 -> 1.8.2
Date: Fri, 25 Dec 2026 17:39:04 +0000
Message-ID: <607317.patch.80f3a6b919c9@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/80f3a6b919c9b1302e0c86931e6ca0f00d2a5eba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173904.6EDk30HThP5ZYBxs49_VTjjuG0SnRJe5u11ria_yIXk@z>

Diff: https://github.com/huggingface/xet-core/compare/v1.8.0...v1.8.2

Changelog: https://github.com/huggingface/xet-core/releases/tag/v1.8.2

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/hf-xet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hf-xet/default.nix b/pkgs/development/python-modules/hf-xet/default.nix
index d988e927824a..be284acc1e16 100644
--- a/pkgs/development/python-modules/hf-xet/default.nix
+++ b/pkgs/development/python-modules/hf-xet/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hf-xet";
-  version = "1.8.0";
+  version = "1.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "xet-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m78BR0ctfJFwpmWy/gM8uDwckK4FL/+xuAQJljlYoY8=";
+    hash = "sha256-v7W8IhS24yNbtc28jw6sgwkQrv0y3NxQ2/siZG+yam0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hf_xet";
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-YE5i6keGkMLLukCUoK09/pAD9deChXimTGqXDUCN7vc=";
+    hash = "sha256-pryI6YwM4283DkG/o4S2vBbPnAoOTfElqPu8p4nMVHw=";
   };
 
   nativeBuildInputs = [
