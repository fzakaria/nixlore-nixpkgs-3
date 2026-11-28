From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcsfuse: 3.11.6 -> 4.2.1
Date: Sat, 28 Nov 2026 17:29:18 +0000
Message-ID: <594648.patch.d753a1e7993f@nixpkgs.nixlore.dev>
In-Reply-To: <594648@nixpkgs.nixlore.dev>
References: <594648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594648/commits/d753a1e7993f251af5dc66eea299164136f8024f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcsfuse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gc/gcsfuse/package.nix b/pkgs/by-name/gc/gcsfuse/package.nix
index 39513089e195..72f7bb7698b4 100644
--- a/pkgs/by-name/gc/gcsfuse/package.nix
+++ b/pkgs/by-name/gc/gcsfuse/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gcsfuse";
-  version = "3.11.6";
+  version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "googlecloudplatform";
     repo = "gcsfuse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Py3K5cLtWB6/SwtckbEbH5xjtOdXatFc4BFoKCKn41E=";
+    hash = "sha256-0cBl45C9HnGgmUFI9p74VDAMPBgg902HuhlbsDKlXr8=";
   };
 
-  vendorHash = "sha256-kEg2U5RCGo0PxFBsSEa5wSnL1K6UsBFWcSpdENxz+58=";
+  vendorHash = "sha256-nf2/c/DYr04ih1pLj1jcBBdJrHQ3UM/QZzF2Skpb7tU=";
 
   subPackages = [
     "."
