From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapids-cmake: 26.08.00 -> 26.12.00
Date: Tue, 20 Oct 2026 11:46:20 +0000
Message-ID: <576366.patch.efb9200422b2@nixpkgs.nixlore.dev>
In-Reply-To: <576366@nixpkgs.nixlore.dev>
References: <576366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576366/commits/efb9200422b297437a9e1b13d62c1d967837d597
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapids-cmake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapids-cmake/package.nix b/pkgs/by-name/ra/rapids-cmake/package.nix
index d14e73dba5f3..18c97110dee1 100644
--- a/pkgs/by-name/ra/rapids-cmake/package.nix
+++ b/pkgs/by-name/ra/rapids-cmake/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rapids-cmake";
-  version = "26.08.00";
+  version = "26.12.00";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "rapidsai";
     repo = "rapids-cmake";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bkdeEr7nXL59WTv5x6EsHENuFft41mC4hD3Ke73NVjA=";
+    hash = "sha256-e6h/7iRiZsdkuD0/+fK5oivnGYqXRrNy1TwniRYA5R4=";
   };
 
   # rapids_cpm_cccl looks for exactly the CCCL release in versions.json (3.4.3 for 26.08), which CUDA 13.4 ships, so
