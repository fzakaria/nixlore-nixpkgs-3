From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btcd: 0.27.0 -> 0.28.0
Date: Thu, 17 Dec 2026 22:58:30 +0000
Message-ID: <603987.patch.50e634d50208@nixpkgs.nixlore.dev>
In-Reply-To: <603987@nixpkgs.nixlore.dev>
References: <603987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603987/commits/50e634d50208b32832bb1db9607544b366921286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
