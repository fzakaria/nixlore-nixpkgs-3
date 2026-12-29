From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] paseo: 0.22.0 -> 0.22.2
Date: Tue, 29 Dec 2026 02:43:38 +0000
Message-ID: <608784.patch.d50191b21913@nixpkgs.nixlore.dev>
In-Reply-To: <608784@nixpkgs.nixlore.dev>
References: <608784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608784/commits/d50191b2191358b7abff758c9306c492de456f56
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.22.0...v0.22.2

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.22.2/CHANGELOG.md

(cherry picked from commit d162459087988ef46821cce5bcd7066485a1e0b9)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 71c66925258c..7435156e9e91 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.22.0";
+  version = "0.22.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CB+gBpF3A3IsqBpYuJmY0xVEDJYF9CVdcpsmiJ50UG4=";
+    hash = "sha256-XSL50VyJaXgOSzibOiDVKPmyfkcKNQYGwMpOVuY1+Qc=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-lL5E99eLe3YtGZCmb5MzCdgOK3iz0uJ08JLfFq+EpyQ=";
+  npmDepsHash = "sha256-pKx/YeVkuWz9JSjpcVVqcgChA6RUnSjjfpVC5xAO4L4=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
