From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgx: 0.14.3 -> 0.14.5
Date: Wed, 16 Dec 2026 18:45:34 +0000
Message-ID: <603339.patch.92beaf578201@nixpkgs.nixlore.dev>
In-Reply-To: <603339@nixpkgs.nixlore.dev>
References: <603339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603339/commits/92beaf578201e8cb8a616b1af30c90cd7fdc9522
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
index ff52235edb58..fb85f6d2c3bb 100644
--- a/pkgs/by-name/rg/rgx/package.nix
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rgx";
-  version = "0.14.3";
+  version = "0.14.5";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "brevity1swos";
     repo = "rgx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CSW+Ksi5478mxmaHgEGj1gS9OdtRkfq903PYjKVUNDc=";
+    hash = "sha256-XRRWGZLA7dO152glj/7ko+6MoJU91rdhgE8OF5i9aGk=";
   };
 
-  cargoHash = "sha256-IdizRSd6g0ODw1ELK8uXUorEff6DqtdFquCMPoGTrug=";
+  cargoHash = "sha256-dtkhXhGirA3gvsY5tlxUfybnCWg6cErrw6AAgIDisfg=";
 
   buildInputs = [ pcre2 ];
 
