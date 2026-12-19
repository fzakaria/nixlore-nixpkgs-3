From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dux-search: 2.2.0 -> 2.2.1
Date: Sat, 19 Dec 2026 09:54:35 +0000
Message-ID: <604588.patch.f74a5a7fe139@nixpkgs.nixlore.dev>
In-Reply-To: <604588@nixpkgs.nixlore.dev>
References: <604588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604588/commits/f74a5a7fe1399673919862f389a78eca83ede572
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-search/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-search/package.nix b/pkgs/by-name/du/dux-search/package.nix
index 539871d92df2..0bc4973961d7 100644
--- a/pkgs/by-name/du/dux-search/package.nix
+++ b/pkgs/by-name/du/dux-search/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-search";
-  version = "2.2.0";
+  version = "2.2.1";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-search";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T5lT4oU2JyAGzxCL1VsHUql5kA5u4QCR2gGGRxacIfQ=";
+    hash = "sha256-ArFmwc9zkU9XXVNuNIlnuUolahhMDUIhG0/sSJ//m/E=";
   };
 
   vendorHash = "sha256-MkRBJPsHHgH2z/hTt8Z6SM/+KNQ8PuipBALW8qbJldE=";
