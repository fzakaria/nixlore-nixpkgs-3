From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] solidcraft: 0.71.0 -> 0.73.0
Date: Sun, 20 Dec 2026 08:36:32 +0000
Message-ID: <604980.patch.f8f80942fe0b@nixpkgs.nixlore.dev>
In-Reply-To: <604980@nixpkgs.nixlore.dev>
References: <604980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604980/commits/f8f80942fe0be310c1f0c6d478f9a88e6282068d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tangency-labs/solidcraft/compare/v0.71.0...v0.73.0

Changelog: https://github.com/tangency-labs/solidcraft/releases/tag/v0.73.0
---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index 9984018edab8..6908036e61ac 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.71.0";
+  version = "0.73.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2hQRkhNvUM7JOayWbnllcADvwAI1V9Etf4CioA0xZqk=";
+    hash = "sha256-4kftj1vY/inJID+KzZzMcJcNQX2kW1KRYPtQ335dzhg=";
   };
 
-  cargoHash = "sha256-a9qmU8X5iHZbRB0hqNTA507qqHThvr85XgJmPuL5TGA=";
+  cargoHash = "sha256-xzh/5R5JRvjEHY5TImVgSvT1pkkTAT4CXMWEckF8OS8=";
 
   cargoBuildFlags = [
     "-p"
