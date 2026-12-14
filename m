From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cashu-cdk: 0.18.7 -> 0.18.8
Date: Mon, 14 Dec 2026 08:01:51 +0000
Message-ID: <602232.patch.d18b8816b735@nixpkgs.nixlore.dev>
In-Reply-To: <602232@nixpkgs.nixlore.dev>
References: <602232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602232/commits/d18b8816b735e69655a2a1b040fecdffd342edf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cashu-cdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cashu-cdk/package.nix b/pkgs/by-name/ca/cashu-cdk/package.nix
index 6214ab2ce835..549e5e182a72 100644
--- a/pkgs/by-name/ca/cashu-cdk/package.nix
+++ b/pkgs/by-name/ca/cashu-cdk/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cashu-cdk";
-  version = "0.18.7";
+  version = "0.18.8";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "cashubtc";
     repo = "cdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pdigSS2S0Z1yh5pYzO5+Fgn1xNcA5WKq2hRqENXoroA=";
+    hash = "sha256-E3ERvokZPBQEgaAcTxRQeFufbzjTRpmzFXpJkQIHQzg=";
   };
 
-  cargoHash = "sha256-uYK+KhoDEzZVkleoUvtc17f3QOiLZ1zUkXwDDp3Ga7M=";
+  cargoHash = "sha256-xHejqrwxCUpOUZJUcZwnkXxwgjj57PA8Oc0/9u//Vc4=";
 
   cargoBuildFlags = [
     "--package=cdk-cli"
