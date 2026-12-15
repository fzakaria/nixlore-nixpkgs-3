From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solidcraft: 0.51.2 -> 0.52.0
Date: Tue, 15 Dec 2026 13:39:30 +0000
Message-ID: <602778.patch.123767488c49@nixpkgs.nixlore.dev>
In-Reply-To: <602778@nixpkgs.nixlore.dev>
References: <602778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602778/commits/123767488c4932b27e007c2f73ba42960b979c70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a61ba8d3f9e765c2a9a3992be682c2281be519ae)
---
 pkgs/by-name/so/solidcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index d8febfe3fdcb..2eb9d59693a6 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -25,17 +25,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "solidcraft";
-  version = "0.51.2";
+  version = "0.52.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tangency-labs";
     repo = "solidcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nZjv/4FoUeEh8wygN6rF+8m+BMkszxNiLWd/ONqAMvk=";
+    hash = "sha256-0F5rQaR9vBoti1kYkiXRwaf4RfjxZWUl0jIn4hmxLGY=";
   };
 
-  cargoHash = "sha256-DXLv9sUBsjWQ8VJooDws1kpV71PPokPdYODee48e35g=";
+  cargoHash = "sha256-K69C0MNYJzwr5VjqHe98C7K80jN0OQ4qmC3evuE+ssc=";
 
   cargoBuildFlags = [
     "-p"
