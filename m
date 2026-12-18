From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/92] repath-studio: 0.4.31 -> 0.4.32
Date: Fri, 18 Dec 2026 20:43:22 +0000
Message-ID: <604396.patch.84fa545ee038@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/84fa545ee038391ae0ed95ce522b5566161572b2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 293a3e3007fac98ffe3ffe104b68cbb2cfd9082e)
---
 pkgs/by-name/re/repath-studio/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
index dc156d308836..7fceb4e266b3 100644
--- a/pkgs/by-name/re/repath-studio/package.nix
+++ b/pkgs/by-name/re/repath-studio/package.nix
@@ -60,13 +60,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "repath-studio";
-  version = "0.4.31";
+  version = "0.4.32";
 
   src = fetchFromGitHub {
     owner = "repath-studio";
     repo = "repath-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DUbsojE+Q1RzbpTUEHH5yzuE3aDoszndN3+irdOEzTk=";
+    hash = "sha256-2HscbgymwiZy9EHRQSBnWZ8CEnMJFPkvWetHuzuhy4c=";
   };
 
   patches = [
@@ -82,7 +82,7 @@ buildNpmPackage (finalAttrs: {
 
   makeCacheWritable = true;
 
-  npmDepsHash = "sha256-/vtryek9CtSJBo6Eby+/LNKAgD0GYZ3oEbMhuvOnA9Q=";
+  npmDepsHash = "sha256-La53wtZf5fcfdI9WjjaaGqI2vnrdcGjE4PVNjq4yG8o=";
 
   nativeBuildInputs = [
     finalAttrs.passthru.clojureWithHome
@@ -245,7 +245,7 @@ buildNpmPackage (finalAttrs: {
 
       dontFixup = true;
 
-      outputHash = "sha256-Koybf/uQZ6KEvrSO0h/AFA6B430WKAkng9p/2xsHmhM=";
+      outputHash = "sha256-9q9nC/13n0Sxuk4LONIFZuy9H5Axemq+rfz2+mivmJw=";
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
     };
