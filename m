From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] ski: 0.6.0 -> 0.6.1
Date: Sat, 31 Oct 2026 20:46:56 +0000
Message-ID: <581531.patch.29dc91b15b70@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/29dc91b15b70991c6c151d733ac9901eb838d99c
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204656.EryLrWD7Vo3jCJIdf7tXf8fRvyKzRWly-ukJ1iS0rTc@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 069a49948feb..d3e5cc4e51e4 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.6.0";
+  version = "0.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oNwqysW5MvXQQ5YXQHRMxTISCnC1OhjDfnFe76eqWw4=";
+    hash = "sha256-luQw+Y0pmqP59r7aAsVhSbe2BIh2CqCZGvJZx8xnbCQ=";
   };
 
-  cargoHash = "sha256-8Kcc/rLfZwRGbpYNZeeS0RYdxNM6MkchCMxwwq65FdU=";
+  cargoHash = "sha256-8vMsL0WGuRe4Wu8DEqyYj3iPxPqtoS9RhJg8l5PMa3U=";
 
   nativeBuildInputs = [
     pkg-config
