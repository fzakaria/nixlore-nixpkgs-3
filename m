From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dux-shell: 2.2.1 -> 2.2.2
Date: Wed, 30 Dec 2026 09:40:20 +0000
Message-ID: <609362.patch.9b383b0d2ee8@nixpkgs.nixlore.dev>
In-Reply-To: <609362@nixpkgs.nixlore.dev>
References: <609362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609362/commits/9b383b0d2ee8d346266b00ff80061314fe467675
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/duxlabs-dev/dux-shell/compare/v2.2.1...v2.2.2

Changelog: https://github.com/duxlabs-dev/dux-shell/releases/tag/v2.2.2
---
 pkgs/by-name/du/dux-shell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
index e06c87b8e36c..dbc63d18c294 100644
--- a/pkgs/by-name/du/dux-shell/package.nix
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -26,7 +26,7 @@ buildGo127Module (
   in
   {
     pname = "dux-shell";
-    version = "2.2.1";
+    version = "2.2.2";
 
     __structuredAttrs = true;
 
@@ -35,12 +35,12 @@ buildGo127Module (
       repo = "dux-shell";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-pejHO+3CNq6TaqyR4S7BvlWvcZm4Tpc+87Bfg/UobXM=";
+      hash = "sha256-WhFMtFIjKNZ9qiZmr1ObLJITqMyO53xkNSNLIkfTi5I=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
 
-    vendorHash = "sha256-5vW0T2AdhkaGnxmhk+mci3Kt7pnnLo+NE/VWcZMf5Ew=";
+    vendorHash = "sha256-Pd4m4OBh3BQNHYSNIsp1S9Oy6jrOBYVFvpZRZEwPBXw=";
 
     tags = [ "withshell" ];
 
