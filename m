From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/92] btcd: 0.27.0 -> 0.28.0
Date: Fri, 18 Dec 2026 20:42:59 +0000
Message-ID: <604396.patch.f9eb7e0b0b90@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/f9eb7e0b0b90c7908d14347bbe7bfa66ed0c1fa3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50e634d50208b32832bb1db9607544b366921286)
---
 pkgs/by-name/bt/btcd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bt/btcd/package.nix b/pkgs/by-name/bt/btcd/package.nix
index c23d1fb6593d..b3702f1d9dc4 100644
--- a/pkgs/by-name/bt/btcd/package.nix
+++ b/pkgs/by-name/bt/btcd/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "btcd";
-  version = "0.27.0";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "btcsuite";
     repo = "btcd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RgoUbHpIujBM6AkqBsR406V/20OUrXYelyqfTPXI0j4=";
+    hash = "sha256-2MHeNzMS274wNXK8S+SMLtMD3xs74kaPLKNFcTl/xBs=";
   };
 
-  vendorHash = "sha256-p99OSye1UowSY3v+SUUyKv8NHGciWcd5sHYAwlDc2WI=";
+  vendorHash = "sha256-CovdocPdFm9dunKusL4N5UrlvRsQ0pN0wl5BHEOJngw=";
 
   subPackages = [
     "."
