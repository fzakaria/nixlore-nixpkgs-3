From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 20.4.0 -> 21.0.0
Date: Thu, 31 Dec 2026 09:31:02 +0000
Message-ID: <609757.patch.f8ace20e181e@nixpkgs.nixlore.dev>
In-Reply-To: <609757@nixpkgs.nixlore.dev>
References: <609757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609757/commits/f8ace20e181e37f958b5dcb8352255314bbcaec9
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/super-productivity/super-productivity/compare/v20.4.0...v21.0.0
---
 pkgs/by-name/su/super-productivity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index f8b2f25b96c4..1370cf03447e 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "20.4.0";
+  version = "21.0.0";
 
   src = fetchFromGitHub {
     owner = "super-productivity";
     repo = "super-productivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ogBzAPG5QmI6FJO9DkyHMulhEIGVhFYAGqcr+p2KQf0=";
+    hash = "sha256-EYhn2gVZMyPAkrWV9UOkxl3L8QnsApI7/+kCF/mhD3o=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -72,7 +72,7 @@ buildNpmPackage (finalAttrs: {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-2NVYDQemSy9TZ7Tz9a8IzD3CY8+OobILOYuP/pYF+l0=";
+      hash = "sha256-asRlAadJ3yB0BBQDttnOVdmL41A591KqB3OSAGUXlPQ=";
     }
   );
 
