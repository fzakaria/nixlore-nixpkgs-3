From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] imgproxy: 4.0.27 -> 4.0.28
Date: Sat, 21 Nov 2026 12:31:21 +0000
Message-ID: <591265.patch.1a7ea4182202@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/1a7ea4182202a0e83c362c175c53653607e2358d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgproxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imgproxy/package.nix b/pkgs/by-name/im/imgproxy/package.nix
index ee78cd50f1ff..57da46164098 100644
--- a/pkgs/by-name/im/imgproxy/package.nix
+++ b/pkgs/by-name/im/imgproxy/package.nix
@@ -13,16 +13,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "imgproxy";
-  version = "4.0.27";
+  version = "4.0.28";
 
   src = fetchFromGitHub {
     owner = "imgproxy";
     repo = "imgproxy";
-    hash = "sha256-ntusd/zzBDK/ZRBOtW15xKpe1QJAOsVEgUknIBd+77A=";
+    hash = "sha256-uA6DM7JJS8MmgchY5O7hU81wX6ZLd63wwiUAQdhsyRw=";
     rev = "v${finalAttrs.version}";
   };
 
-  vendorHash = "sha256-QULisDX3GLXmSFXElg+sJ3+tHbn0PvPkXJzClf97y+8=";
+  vendorHash = "sha256-qlMRONmDfUOnai73Zr5zZtsnvx+uitK/zsrWb1PkZM8=";
 
   nativeBuildInputs = [
     pkg-config
