From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidcraft: 0.73.0 -> 0.75.0
Date: Sun, 27 Dec 2026 10:04:45 +0000
Message-ID: <607978.patch.e380cc751e39@nixpkgs.nixlore.dev>
In-Reply-To: <607978@nixpkgs.nixlore.dev>
References: <607978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607978/commits/e380cc751e390a8e3a3ebde3c2709734698cc120
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tangency-labs/solidcraft/compare/v0.73.0...v0.75.0

Changelog: https://github.com/tangency-labs/solidcraft/releases/tag/v0.75.0
---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index 6908036e61ac..8258702c9587 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.73.0";
+  version = "0.75.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4kftj1vY/inJID+KzZzMcJcNQX2kW1KRYPtQ335dzhg=";
+    hash = "sha256-CJqeNpbr0+TMZGTDKk6yXZKu9nCkcxzKHb/Zy5RBzcA=";
   };
 
-  cargoHash = "sha256-xzh/5R5JRvjEHY5TImVgSvT1pkkTAT4CXMWEckF8OS8=";
+  cargoHash = "sha256-0CPLrXWFv4o6jo6Ze5w+9G5Ql8TCFQ30TiDQ+iSUxDE=";
 
   cargoBuildFlags = [
     "-p"
