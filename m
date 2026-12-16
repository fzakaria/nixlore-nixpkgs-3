From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glab: 1.138.0 -> 1.140.0
Date: Wed, 16 Dec 2026 21:31:24 +0000
Message-ID: <603417.patch.2424c316610a@nixpkgs.nixlore.dev>
In-Reply-To: <603417@nixpkgs.nixlore.dev>
References: <603417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603417/commits/2424c316610a3ce11dbdee99a4b907c35ff95d6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 339582053721..555502b683d7 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.138.0";
+  version = "1.140.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zM2vdouF4Dsk6qF0BduXSz6G8QAqlRlATFTvhZ6LCeg=";
+    hash = "sha256-ig9ywRoOcC/aohEETfJcsfpt7a/KYQWZHRlZPipJtgM=";
   };
 
-  vendorHash = "sha256-aJYUqHgLA5a7dGPxHHCKEnvzrMG2x3sU3Qikn61N58A=";
+  vendorHash = "sha256-ytUdDONslF/rI276VStE0SpOS7goEvKSE5GNDMhF98s=";
 
   ldflags = [
     "-s"
