From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tidal-hifi: 9.0.1 -> 9.1.0
Date: Tue, 22 Dec 2026 18:51:06 +0000
Message-ID: <606060.patch.3c234e5c9da7@nixpkgs.nixlore.dev>
In-Reply-To: <606060@nixpkgs.nixlore.dev>
References: <606060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606060/commits/3c234e5c9da7c36020754617e65997388cb36e49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-hifi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 5df453263136..b264c7f79d50 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -92,13 +92,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "tidal-hifi";
-  version = "9.0.1";
+  version = "9.1.0";
 
   src = fetchFromGitHub {
     owner = "Mastermindzh";
     repo = "tidal-hifi";
     tag = finalAttrs.version;
-    hash = "sha256-kJ6AHR/c8LQssydOQdQGA6dPrWVJenLldK8niJPwz4k=";
+    hash = "sha256-PizYbljCQhgFwhOGfXmiGKXmrHSuZKeg7LvafIrgiTg=";
   };
 
   nativeBuildInputs = [
@@ -107,7 +107,7 @@ buildNpmPackage (finalAttrs: {
     copyDesktopItems
   ];
 
-  npmDepsHash = "sha256-/8e7ZjQYZQ3uoBTxiPUGSakXIl0bjziTUTLUUQJKLm0=";
+  npmDepsHash = "sha256-vrDO+8bywWbGP4dxbCZ6ecWlrOdOTsvbLwnTmtlFBfs=";
   forceGitDeps = true;
   makeCacheWritable = true;
 
