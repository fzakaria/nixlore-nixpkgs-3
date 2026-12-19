From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dux-shell: 2.2.0 -> 2.2.1
Date: Sat, 19 Dec 2026 09:54:34 +0000
Message-ID: <604588.patch.75dbddec002d@nixpkgs.nixlore.dev>
In-Reply-To: <604588@nixpkgs.nixlore.dev>
References: <604588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604588/commits/75dbddec002d1270393b9e908be06bb4d5e47ee1
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
index ab8165125c4c..e06c87b8e36c 100644
--- a/pkgs/by-name/du/dux-shell/package.nix
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -26,7 +26,7 @@ buildGo127Module (
   in
   {
     pname = "dux-shell";
-    version = "2.2.0";
+    version = "2.2.1";
 
     __structuredAttrs = true;
 
@@ -35,12 +35,12 @@ buildGo127Module (
       repo = "dux-shell";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-BsjBcfCaOA/ZwMw+vqGbyQ5ejFAu2UbThTT0bn5bfw0=";
+      hash = "sha256-pejHO+3CNq6TaqyR4S7BvlWvcZm4Tpc+87Bfg/UobXM=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
 
-    vendorHash = "sha256-WM2wo9z7JiOncoXfR3oixndoRwc1Iu6DrjrIx1iymBY=";
+    vendorHash = "sha256-5vW0T2AdhkaGnxmhk+mci3Kt7pnnLo+NE/VWcZMf5Ew=";
 
     tags = [ "withshell" ];
 
