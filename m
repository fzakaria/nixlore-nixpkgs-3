From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] effectcraft: 0.26.0 -> 0.27.0
Date: Wed, 23 Dec 2026 08:54:32 +0000
Message-ID: <606321.patch.591054a28990@nixpkgs.nixlore.dev>
In-Reply-To: <606321@nixpkgs.nixlore.dev>
References: <606321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606321/commits/591054a2899079d113e72577bbb050babdb5a07c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/effectcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ef/effectcraft/package.nix b/pkgs/by-name/ef/effectcraft/package.nix
index 0237acdd00cd..50352f1ddde4 100644
--- a/pkgs/by-name/ef/effectcraft/package.nix
+++ b/pkgs/by-name/ef/effectcraft/package.nix
@@ -35,7 +35,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "effectcraft";
-  version = "0.26.0";
+  version = "0.27.0";
 
   __structuredAttrs = true;
 
@@ -43,10 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "effectcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Aw+0Doy1xMDJQBpxgJhXE9l7f9rhbyvchFU4bJbwFeg=";
+    hash = "sha256-Yo+cOzur0Oj3c4HR2Q0/AeRUqLTNGw5dDLSietAk0EY=";
   };
 
-  cargoHash = "sha256-WHHS1MWMjwv8CrBilZWC2sNe3vUic0VW5g3Oc0ayEXE=";
+  cargoHash = "sha256-j0s799IJN878mwP9B2gvq38UHde09Ld4BEfgyIicEd4=";
 
   cargoBuildFlags = [
     "--package=effectcraft"
