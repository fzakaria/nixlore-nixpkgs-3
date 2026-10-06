From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kpt: 1.0.0-beta.55 -> 1.1.1
Date: Tue, 06 Oct 2026 21:57:30 +0000
Message-ID: <571082.patch.51d2450654ad@nixpkgs.nixlore.dev>
In-Reply-To: <571082@nixpkgs.nixlore.dev>
References: <571082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571082/commits/51d2450654ad8cad3d2d2a505bfc56c2a867318f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kp/kpt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kp/kpt/package.nix b/pkgs/by-name/kp/kpt/package.nix
index a4a30e4e3057..c76ec2cdb404 100644
--- a/pkgs/by-name/kp/kpt/package.nix
+++ b/pkgs/by-name/kp/kpt/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kpt";
-  version = "1.0.0-beta.55";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "kptdev";
     repo = "kpt";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MVrJUsMpt1L56ezy2b2G6Aac9kpe4QgfSosR+PeTuBQ=";
+    hash = "sha256-YxiXRm8e73ueZ50QpIrIUQqB/ulAi4LwOQQCeqbIUuE=";
   };
 
-  vendorHash = "sha256-2jJCvBtTiIYmpxA92p8eZnKl1UO74pKr1YFRH14keZY=";
+  vendorHash = "sha256-kyv3IV8qTbh8FwHAZ1yKV8G3mIWaePMOzesW6zsFmt4=";
 
   subPackages = [ "." ];
 
