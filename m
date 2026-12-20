From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] solidcraft: 0.68.0 -> 0.71.0
Date: Sun, 20 Dec 2026 08:36:29 +0000
Message-ID: <604980.patch.94ba1c60e5e7@nixpkgs.nixlore.dev>
In-Reply-To: <604980@nixpkgs.nixlore.dev>
References: <604980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604980/commits/94ba1c60e5e7749ad259a3244a42b077fce4c5df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220083629.E8O96lOs6nCHqz1H2e8x_dxvwzn8CEZQmXeAhjbOIgg@z>

Diff: https://github.com/tangency-labs/solidcraft/compare/v0.68.0...v0.71.0

Changelog: https://github.com/tangency-labs/solidcraft/releases/tag/v0.71.0
---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index 49c4386873a8..770344a45353 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.68.0";
+  version = "0.71.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EUgI8YfxilFTYCVOMmcLcLpCk7wAlPQDVDIUxtFF8d8=";
+    hash = "sha256-2hQRkhNvUM7JOayWbnllcADvwAI1V9Etf4CioA0xZqk=";
   };
 
-  cargoHash = "sha256-QVLpYqdWjhQEkOLWOBn/b7FiaSc3kEPQFHATlNgPzgA=";
+  cargoHash = "sha256-a9qmU8X5iHZbRB0hqNTA507qqHThvr85XgJmPuL5TGA=";
 
   cargoBuildFlags = [
     "-p"
