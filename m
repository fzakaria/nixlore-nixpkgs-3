From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgx: 0.14.3 -> 0.14.4
Date: Wed, 16 Dec 2026 18:45:34 +0000
Message-ID: <603339.patch.2e0fecd21fd5@nixpkgs.nixlore.dev>
In-Reply-To: <603339@nixpkgs.nixlore.dev>
References: <603339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603339/commits/2e0fecd21fd5ab9186642f8144baab283ce040e9
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index ff52235edb58..0288f24a7c0e 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rgx";
-  version = "0.14.3";
+  version = "0.14.4";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "brevity1swos";
     repo = "rgx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CSW+Ksi5478mxmaHgEGj1gS9OdtRkfq903PYjKVUNDc=";
+    hash = "sha256-C6yI5TrIISlJ1E+lsT6KeSyExCb4rJYUpSzTxu6+fi4=";
   };
 
-  cargoHash = "sha256-IdizRSd6g0ODw1ELK8uXUorEff6DqtdFquCMPoGTrug=";
+  cargoHash = "sha256-iXnrr5IlF2nvhQj7nd+FjI3XiIfL9sHxgDTulTmHhAw=";
 
   buildInputs = [ pcre2 ];
 
