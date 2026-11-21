From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] fzf: 0.75.0 -> 0.76.0
Date: Sat, 21 Nov 2026 12:32:07 +0000
Message-ID: <591265.patch.c68602720daa@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/c68602720daa0a9c6fd4d2c5ed3766133e3d6272
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf/package.nix b/pkgs/by-name/fz/fzf/package.nix
index c34e42a1fdd6..07809fc53254 100644
--- a/pkgs/by-name/fz/fzf/package.nix
+++ b/pkgs/by-name/fz/fzf/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "fzf";
-  version = "0.75.0";
+  version = "0.76.0";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "junegunn";
     repo = "fzf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EPdLgDjca139SE99l7UX2L/OEV+0THAWsTgthv1A4JM=";
+    hash = "sha256-BGcNH3VTWGtjpiGo7L3gD3L9uZlHu7L4FTTYxtq9UzM=";
   };
 
-  vendorHash = "sha256-NojjUf/3c4q4B96eQ/qcI+GdRvHakHUyMRaQ6/IZpEw=";
+  vendorHash = "sha256-uzqrhBQRMzBdjuY+dWjVWkJDWqFSf57DhoU3W3amjCY=";
 
   env.CGO_ENABLED = 0;
 
