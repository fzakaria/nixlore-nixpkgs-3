From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just-lsp: 0.13.0 -> 0.13.1
Date: Mon, 14 Dec 2026 06:03:58 +0000
Message-ID: <602198.patch.152468128f1f@nixpkgs.nixlore.dev>
In-Reply-To: <602198@nixpkgs.nixlore.dev>
References: <602198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602198/commits/152468128f1f4748aa2d6826841e01cd13654451
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/just-lsp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/just-lsp/package.nix b/pkgs/by-name/ju/just-lsp/package.nix
index b45c2a2bdd0c..746d295ae707 100644
--- a/pkgs/by-name/ju/just-lsp/package.nix
+++ b/pkgs/by-name/ju/just-lsp/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "just-lsp";
-  version = "0.13.0";
+  version = "0.13.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "terror";
     repo = "just-lsp";
     tag = finalAttrs.version;
-    hash = "sha256-FkmFZI68q402ix5oL+wpQugIveeXV2cZLJrQTRV6T/0=";
+    hash = "sha256-1z59ATkXxASLir2NgMSqu8QD0oWKekBl7G5rDuXL31Q=";
   };
 
-  cargoHash = "sha256-6WtVh37BPIIlDRjPQG8pLUm7nsIvTS8HHl2wrwB166M=";
+  cargoHash = "sha256-benQp2YxU4S3wPH5QAkb+D82Zwi1Z7Twef63/StFg/w=";
 
   # The release profile disables the debug_assert! that
   # tree_walker::tests::find_unknown_kind expects to panic.
