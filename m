From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] opencode: 2.5.0 -> 2.5.1
Date: Sat, 21 Nov 2026 12:31:33 +0000
Message-ID: <591265.patch.658898a9a5a3@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/658898a9a5a3977483e19d218e4f18fb20ae77ce
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.5.1
Diff: https://github.com/anomalyco/opencode/compare/v2.5.0...v2.5.1
---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index ad731acde454..b82005622fac 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.5.0";
+  version = "2.5.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HhubMIgxMr+1YcE5hbUoVdty13DTB0igYtnf0bSzfnc=";
+    hash = "sha256-X+eH+8sXI22E69d5zDWLtISmPag/T/32Q8qt7euEM2c=";
   };
 
   postPatch =
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   bunDeps = fetchBunDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-6eGoLxuDWXzMIkQnjrVOuhZpIYGApTuR6gcFs9UKXf0=";
+    hash = "sha256-JD3M2ZXdpoOSLM6KawcIaSvYvPe0FDRtvhLalgnf3pA=";
   };
 
   nativeBuildInputs = [
