From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] paseo: 0.21.3 -> 0.21.5
Date: Fri, 01 Jan 2027 09:52:32 +0000
Message-ID: <610097.patch.e22f0e578cae@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/e22f0e578caecc8ede6ce49ba98c9b0a2258d536
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.21.3...v0.21.5

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.21.5/CHANGELOG.md

(cherry picked from commit 3cff1d2a27306ac2910fe2b84f801d6be1a9d125)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 30d9e36c9c05..19011317561b 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.21.3";
+  version = "0.21.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mFcIvPrga7uQy8DCYXMCYx5Cn5HBoZEaVPnbFikZza4=";
+    hash = "sha256-O6hag4+NOuojLfLJRrsfEHB1w5drHLS7buCqeFNIKS0=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-49pKElP1j7KV/HbTSo6anLHRvrSGDEg1A3QyE6j8oEo=";
+  npmDepsHash = "sha256-snh+Jb/hkyJs1s4T/QYcYvR8HoQQl9UGq/97jbAzpNQ=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
