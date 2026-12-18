From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] dux-gop: 2.1.1 -> 2.2.0
Date: Fri, 18 Dec 2026 12:37:03 +0000
Message-ID: <604193.patch.9e71673f1bf7@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/9e71673f1bf709821a5c70b35c63c39c23787224
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123703.YW4DRkpymi2j7Rf2PZIFL9hwr_6bwV0KwKdsWx78P1Y@z>

---
 pkgs/by-name/du/dux-gop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-gop/package.nix b/pkgs/by-name/du/dux-gop/package.nix
index 342fd8ecfe88..3e57a529bb14 100644
--- a/pkgs/by-name/du/dux-gop/package.nix
+++ b/pkgs/by-name/du/dux-gop/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dux-gop";
-  version = "2.1.1";
+  version = "2.2.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGo127Module (finalAttrs: {
     owner = "duxlabs-dev";
     repo = "dux-gop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cIgKTjylOaShxgTedHywHi4Sk3bzSrooY+E2grlK3WU=";
+    hash = "sha256-FsI+MP2f8vUqWQs0xyXk32J/IZGBGBPsNX85eEsr/WY=";
   };
 
   vendorHash = "sha256-ajtmBCQ4OdIpjOQeiL+hj3e6PL2Np4NLnMAcA1AsW/w=";
