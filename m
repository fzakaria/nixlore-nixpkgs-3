From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: 0.76.0 -> 0.77.0
Date: Sun, 27 Dec 2026 00:21:36 +0000
Message-ID: <607827.patch.c36cd44225fb@nixpkgs.nixlore.dev>
In-Reply-To: <607827@nixpkgs.nixlore.dev>
References: <607827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607827/commits/c36cd44225fb3ffdd2b615a079a9bf4333025826
X-GitHub-Login: r-ryantm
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
