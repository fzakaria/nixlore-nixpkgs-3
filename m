From: "Camilo Vera" <camilo@fvv.cl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glab: 1.140.0 -> 1.141.0
Date: Sat, 26 Dec 2026 23:55:47 +0000
Message-ID: <607817.patch.f345722d7b6d@nixpkgs.nixlore.dev>
In-Reply-To: <607817@nixpkgs.nixlore.dev>
References: <607817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607817/commits/f345722d7b6d476667f25399818cc1b700b4e195
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glab/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glab/package.nix b/pkgs/by-name/gl/glab/package.nix
index 555502b683d7..3f6458c0abda 100644
--- a/pkgs/by-name/gl/glab/package.nix
+++ b/pkgs/by-name/gl/glab/package.nix
@@ -13,7 +13,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "glab";
-  version = "1.140.0";
+  version = "1.141.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGo127Module (finalAttrs: {
     owner = "gitlab-org";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ig9ywRoOcC/aohEETfJcsfpt7a/KYQWZHRlZPipJtgM=";
+    hash = "sha256-ITOJFCUxfstoZGp+9v38ZlsrtLUHep0xPbNl0hmnagM=";
   };
 
-  vendorHash = "sha256-ytUdDONslF/rI276VStE0SpOS7goEvKSE5GNDMhF98s=";
+  vendorHash = "sha256-efL4BESrsDWz9vBEb0xV15aMOlIdYiYKQ+stEfVPCAw=";
 
   ldflags = [
     "-s"
