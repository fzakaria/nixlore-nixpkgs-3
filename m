From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] paseo: 0.22.2 -> 0.22.3
Date: Fri, 01 Jan 2027 09:52:36 +0000
Message-ID: <610097.patch.1f43d71bd210@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/1f43d71bd2104d322e1122adda56ab222b2e0026
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.22.2...v0.22.3

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.22.3/CHANGELOG.md

(cherry picked from commit 8c59cc3068b2880242491af6502141992b2f2d21)
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 7435156e9e91..10b5589183e3 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.22.2";
+  version = "0.22.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XSL50VyJaXgOSzibOiDVKPmyfkcKNQYGwMpOVuY1+Qc=";
+    hash = "sha256-TvCin9SL+74G81Q88CEG+V2Z34m5gJOEPeOGmxxwTYw=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-pKx/YeVkuWz9JSjpcVVqcgChA6RUnSjjfpVC5xAO4L4=";
+  npmDepsHash = "sha256-HsGsCxu+7nKPh7oei4iWnD9SHC0jL3c4L58PzQ2/70w=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
