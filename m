From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] deno: 2.9.9 -> 2.9.10
Date: Fri, 11 Dec 2026 13:19:10 +0000
Message-ID: <600794.patch.1eb962710669@nixpkgs.nixlore.dev>
In-Reply-To: <600794@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794/commits/1eb9627106693305ff0ae9fc103a79f816db96ea
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 6de2618dc8bd..673baf7ef327 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -39,7 +39,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
-  version = "2.9.9";
+  version = "2.9.10";
 
   __structuredAttrs = true;
 
@@ -54,10 +54,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "deno";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true; # required for tests
-    hash = "sha256-UkyuV980fiPSVXAGs9O5LMCSo/WH0rl7PHvWnauP/Kk";
+    hash = "sha256-F392u4Ijv3pQxXYYc2jFufMOeV7gubERjzc+MrzkIHU=";
   };
 
-  cargoHash = "sha256-I7uEIFbCfuOKDkQZEVs894SRVIwRcdjJRG/UFaaQVOk=";
+  cargoHash = "sha256-qJtK4HYh7w/ffhKnz4feRPunKWG+5psotPBM9v8u7/4=";
 
   patches = [
     ./patches/0002-tests-replace-hardcoded-paths.patch
