From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] paseo: 0.22.3 -> 0.22.4
Date: Fri, 01 Jan 2027 09:52:37 +0000
Message-ID: <610097.patch.91d81f09594b@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/91d81f09594b7cd2c92b4a1230c327cf98898544
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.22.3...v0.22.4

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.22.4/CHANGELOG.md

(cherry picked from commit cf8e36e2b865d6a5646d3bae073c6151e193effc)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 10b5589183e3..4facbcf423ba 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.22.3";
+  version = "0.22.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TvCin9SL+74G81Q88CEG+V2Z34m5gJOEPeOGmxxwTYw=";
+    hash = "sha256-VAvPVEfpJxt+1iOPOGrpZCbGtD+1HdnvSl5Li3sTR3c=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-HsGsCxu+7nKPh7oei4iWnD9SHC0jL3c4L58PzQ2/70w=";
+  npmDepsHash = "sha256-aOguiIDlmPC1+qQ5M8bsI3ZKpRCo/G4eX9/FRwcQCBA=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
