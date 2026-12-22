From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 20.1.0 -> 20.4.0
Date: Tue, 22 Dec 2026 21:21:49 +0000
Message-ID: <606147.patch.519f01e9d59f@nixpkgs.nixlore.dev>
In-Reply-To: <606147@nixpkgs.nixlore.dev>
References: <606147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606147/commits/519f01e9d59f6ec0c7d214fcde28f8b575b273a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super-productivity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 7fad6a620bd7..f8b2f25b96c4 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -19,13 +19,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "20.1.0";
+  version = "20.4.0";
 
   src = fetchFromGitHub {
     owner = "super-productivity";
     repo = "super-productivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w6vPWekIHow9if1pULoqEezTK7tvp5xGQ3XGLzBVCmU=";
+    hash = "sha256-ogBzAPG5QmI6FJO9DkyHMulhEIGVhFYAGqcr+p2KQf0=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -72,7 +72,7 @@ buildNpmPackage (finalAttrs: {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-0W7LWxsyQQ/qtmD6pPgL7K27ayTR2xFWltqG0mN3bDQ=";
+      hash = "sha256-2NVYDQemSy9TZ7Tz9a8IzD3CY8+OobILOYuP/pYF+l0=";
     }
   );
 
