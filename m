From: "Yuriy Taraday" <yuriy@taraday.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orion-browser: 151 -> 155
Date: Sun, 20 Dec 2026 15:21:03 +0000
Message-ID: <605086.patch.11cbf7fde6fe@nixpkgs.nixlore.dev>
In-Reply-To: <605086@nixpkgs.nixlore.dev>
References: <605086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605086/commits/11cbf7fde6feb698a76295bad948c3c90de548ef
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orion-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orion-browser/package.nix b/pkgs/by-name/or/orion-browser/package.nix
index 0a6bf469d4c4..0900bf2b0f38 100644
--- a/pkgs/by-name/or/orion-browser/package.nix
+++ b/pkgs/by-name/or/orion-browser/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "orion-browser";
-  version = "151";
+  version = "155";
 
   src = fetchurl {
     url = "https://cdn.kagi.com/updates/26_0/${finalAttrs.version}.zip";
-    hash = "sha256-d6Va5mwN+ulAaFbo4dIKENzQammRdfkFnqOV2zmPgQA=";
+    hash = "sha256-Vg0KHABxDQINAHIlGbpYy89mPb9EfU8lAYVAQYGtR1M=";
   };
 
   strictDeps = true;
