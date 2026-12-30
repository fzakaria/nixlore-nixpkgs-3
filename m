From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silo: 2026-12-07T07-00-00Z -> 2026-12-26T00-00-00Z
Date: Wed, 30 Dec 2026 06:32:07 +0000
Message-ID: <609310.patch.9b13b5037233@nixpkgs.nixlore.dev>
In-Reply-To: <609310@nixpkgs.nixlore.dev>
References: <609310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609310/commits/9b13b5037233a358cf37dbe823100bbbf96cbb2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
index ec526a0fce6f..52f933e92a43 100644
--- a/pkgs/by-name/si/silo/package.nix
+++ b/pkgs/by-name/si/silo/package.nix
@@ -36,16 +36,16 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "silo";
-  version = "2026-12-07T07-00-00Z";
+  version = "2026-12-26T00-00-00Z";
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "silo";
     tag = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-3gnlS2e/LAugPGBy+8wDKnSECe8wyWvgdsChuCPsTNQ=";
+    hash = "sha256-lg0M3Gtxl2LV5Hwjyj+XztcY1PC5FnxbR7tjmOi/FDI=";
   };
 
-  vendorHash = "sha256-ULYF41hcca/8ojeACplLo+ZxMgu4Ydt5IbPw+8gJNlY=";
+  vendorHash = "sha256-YWMEp0t8jolcipNv9+fhzLJuABgf90uMK1k128ktIH4=";
 
   subPackages = [ "." ];
 
