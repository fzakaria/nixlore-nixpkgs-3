From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] obs-studio-plugins.obs-teleport: 0.8.0 -> 0.8.1
Date: Sat, 21 Nov 2026 12:31:21 +0000
Message-ID: <591265.patch.33554bef9351@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/33554bef9351f4e51a675997e249be1e748510a6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio-plugin-set/plugins/obs-teleport/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-teleport/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-teleport/package.nix
index 34c342b62fdd..9137e14f30d3 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-teleport/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-teleport/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "obs-teleport";
-  version = "0.8.0";
+  version = "0.8.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "fzwoch";
     repo = "obs-teleport";
     tag = finalAttrs.version;
-    hash = "sha256-tGVtTVk20LqTi/dzgZUeXxTAWFh0YGho8Ch4CIfCVyM=";
+    hash = "sha256-IsnsnI8qTNZO4wKeDmaRgRSlIZ1KLz07b037YIiZmXY=";
   };
 
-  vendorHash = "sha256-scc/ycMZyYhGrt9lpxVwKIGVpF8TNCtld86qHbewGEU=";
+  vendorHash = "sha256-TV+4oc6FISWCDY1UoTU1xdPrAZvSn0EVlIu+BG0lg9Q=";
 
   buildInputs = [
     libjpeg
