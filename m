From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solidcraft: 0.73.0 -> 0.74.0
Date: Sun, 27 Dec 2026 10:04:45 +0000
Message-ID: <607978.patch.44620ad3a2f4@nixpkgs.nixlore.dev>
In-Reply-To: <607978@nixpkgs.nixlore.dev>
References: <607978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607978/commits/44620ad3a2f44929d4b20fa28f9143d2f0eb8898
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227100445.XHPpZiRYJ9rDJX6OgppHDeQgSVhbVDF_Hxt_VbW-wdA@z>

Diff: https://github.com/tangency-labs/solidcraft/compare/v0.73.0...v0.74.0

Changelog: https://github.com/tangency-labs/solidcraft/releases/tag/v0.74.0
---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index 6908036e61ac..b584aa62b6c7 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.73.0";
+  version = "0.74.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4kftj1vY/inJID+KzZzMcJcNQX2kW1KRYPtQ335dzhg=";
+    hash = "sha256-b3MgyIEAbPxgT+RCRSa3t6w5ONXiXyuYg3DQlitcT7k=";
   };
 
-  cargoHash = "sha256-xzh/5R5JRvjEHY5TImVgSvT1pkkTAT4CXMWEckF8OS8=";
+  cargoHash = "sha256-/u0X/FWPi/6MEelqnkV+q4xfzSqkw9g2FdRZC8MFyMk=";
 
   cargoBuildFlags = [
     "-p"
