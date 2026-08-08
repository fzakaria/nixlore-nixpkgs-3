From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/86] dux-search: 2.2.1 -> 2.2.2
Date: Sat, 08 Aug 2026 19:58:32 +0000
Message-ID: <550583.patch.fba58fef6d01@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/fba58fef6d011ba491556b4992b3541c3f3a51a5
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-search/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-search/package.nix b/pkgs/by-name/du/dux-search/package.nix
index 0bc4973961d7..be1cadc77d45 100644
--- a/pkgs/by-name/du/dux-search/package.nix
+++ b/pkgs/by-name/du/dux-search/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-search";
-  version = "2.2.1";
+  version = "2.2.2";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-search";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ArFmwc9zkU9XXVNuNIlnuUolahhMDUIhG0/sSJ//m/E=";
+    hash = "sha256-tC9ie2mz2bu0j3chQeBaWzAEk4TRJMfXagOnT9hGGWQ=";
   };
 
   vendorHash = "sha256-MkRBJPsHHgH2z/hTt8Z6SM/+KNQ8PuipBALW8qbJldE=";
