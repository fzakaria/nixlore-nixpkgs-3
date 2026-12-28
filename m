From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nova: 3.12.5 -> 3.13.1
Date: Mon, 28 Dec 2026 14:16:55 +0000
Message-ID: <608511.patch.d6dee9040763@nixpkgs.nixlore.dev>
In-Reply-To: <608511@nixpkgs.nixlore.dev>
References: <608511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608511/commits/d6dee90407635ed2ab35a282136e2b929937eb97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nova/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nova/package.nix b/pkgs/by-name/no/nova/package.nix
index 224a0ec07d36..5601903a3574 100644
--- a/pkgs/by-name/no/nova/package.nix
+++ b/pkgs/by-name/no/nova/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nova";
-  version = "3.12.5";
+  version = "3.13.1";
 
   src = fetchFromGitHub {
     owner = "FairwindsOps";
     repo = "nova";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lJcv7QU63Za9Ytyp1PKoMIiIhf9n7/APnkXO/6VGK7Y=";
+    hash = "sha256-HRrxWa0mwhu7WKPPUTHwZ0Z1RveHC0Sd0nV3FQygegk=";
   };
 
-  vendorHash = "sha256-3SsDCMpiXnkP1HYVUjCvQZGV4oGZn5MhnNs12QxYxmM=";
+  vendorHash = "sha256-6Uwpb/rmhohDFbweVOaFOshVkjLa2+UpivKwTbnZJyM=";
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
