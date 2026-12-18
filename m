From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] fzf: 0.76.0 -> 0.77.0
Date: Fri, 18 Dec 2026 23:03:07 +0000
Message-ID: <604439.patch.cd651285fd16@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/cd651285fd169adc93001dd64510fe0347fa0b54
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fz/fzf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fz/fzf/package.nix b/pkgs/by-name/fz/fzf/package.nix
index 07809fc53254..5a386407a3c1 100644
--- a/pkgs/by-name/fz/fzf/package.nix
+++ b/pkgs/by-name/fz/fzf/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "fzf";
-  version = "0.76.0";
+  version = "0.77.0";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
     owner = "junegunn";
     repo = "fzf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BGcNH3VTWGtjpiGo7L3gD3L9uZlHu7L4FTTYxtq9UzM=";
+    hash = "sha256-lEOZcUXsUr4a4io7Eu0ejJXYT/sDcnCMhSMrx1UoMP0=";
   };
 
   vendorHash = "sha256-uzqrhBQRMzBdjuY+dWjVWkJDWqFSf57DhoU3W3amjCY=";
