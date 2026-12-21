From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obfs4: 0.10.1 -> 0.10.2
Date: Mon, 21 Dec 2026 16:39:04 +0000
Message-ID: <605609.patch.cafc0ba6a0fb@nixpkgs.nixlore.dev>
In-Reply-To: <605609@nixpkgs.nixlore.dev>
References: <605609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605609/commits/cafc0ba6a0fb0cd7430ed197151474e8dff362ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obfs4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obfs4/package.nix b/pkgs/by-name/ob/obfs4/package.nix
index 042aff23909e..cbd632a1bb2e 100644
--- a/pkgs/by-name/ob/obfs4/package.nix
+++ b/pkgs/by-name/ob/obfs4/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "obfs4";
-  version = "0.10.1";
+  version = "0.10.2";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     # will collide with lyrebird Gtk3 program.
     repo = "lyrebird";
     tag = finalAttrs.version;
-    hash = "sha256-7nk904it7H+jFe3xdFnV7vGCCY79Z2dE5UMtiBLUWYI=";
+    hash = "sha256-wgzsARswVUhk75UZeOSu3Lr2LuHqncyFRi3Tbtbrcv0=";
   };
 
-  vendorHash = "sha256-6psAXTrp1k8Su32VP9xuvE62fc8VlkFHM3JB8lRCNf0=";
+  vendorHash = "sha256-vdUOM0KFGzkGKt1dMF+IDqYi8jDvUNc6inDFoloAffY=";
 
   ldflags = [
     "-s"
