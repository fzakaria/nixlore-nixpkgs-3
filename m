From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin-3k: 3000.24.0 -> 3000.24.1
Date: Tue, 15 Dec 2026 16:46:50 +0000
Message-ID: <602852.patch.36dca94c0edb@nixpkgs.nixlore.dev>
In-Reply-To: <602852@nixpkgs.nixlore.dev>
References: <602852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602852/commits/36dca94c0edb65af0d0148974d74c03fbbbd7a36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 189dce85d162484b455db50f4074692abe38a85b)
---
 pkgs/by-name/ol/olivetin-3k/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olivetin-3k/package.nix b/pkgs/by-name/ol/olivetin-3k/package.nix
index 25d5a594840b..96a1bf4dce04 100644
--- a/pkgs/by-name/ol/olivetin-3k/package.nix
+++ b/pkgs/by-name/ol/olivetin-3k/package.nix
@@ -16,18 +16,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "olivetin";
-  version = "3000.24.0";
+  version = "3000.24.1";
 
   src = fetchFromGitHub {
     owner = "OliveTin";
     repo = "OliveTin";
     tag = finalAttrs.version;
-    hash = "sha256-bJoYVlHC4b78XDOkuX5DSV1UboeNZwPV0hQ4OQRkt2k=";
+    hash = "sha256-kK+PuDE15QcdZyokJPTNHhD3w9b90ML7JYu73xnuEB4=";
   };
 
   modRoot = "service";
 
-  vendorHash = "sha256-1M2n3pQpSH9lw93iTOMN5vh0aVZgXn34QLHzAaQE/Wk=";
+  vendorHash = "sha256-qAMjz8vXR512/NAIKYRAhCQbnF+Mnq9fW/mSvyyk0oo=";
 
   subPackages = [ "." ];
 
@@ -82,7 +82,7 @@ buildGoModule (finalAttrs: {
     pname = "olivetin-webui";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-cQv6XPJDzcLhvWpvFi8JUwrprenRX1hpQ2FMVzRu4GI=";
+    npmDepsHash = "sha256-E0vtAmbdZmkPDOf6dExLHDmy57IMBjOh0mxq1kwubfg=";
 
     sourceRoot = "${finalAttrs.src.name}/frontend";
 
