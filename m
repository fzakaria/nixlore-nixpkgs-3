From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sone: 0.23.0 -> 0.24.0
Date: Mon, 21 Dec 2026 18:40:56 +0000
Message-ID: <605644.patch.735ca3a142bd@nixpkgs.nixlore.dev>
In-Reply-To: <605644@nixpkgs.nixlore.dev>
References: <605644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605644/commits/735ca3a142bdc88f0668fc2df68e85736552a8d6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lullabyX/sone/compare/v0.23.0...v0.24.0

Changelog: https://github.com/lullabyX/sone/releases/tag/v0.24.0
---
 pkgs/by-name/so/sone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sone/package.nix b/pkgs/by-name/so/sone/package.nix
index 2a60c1dc2b7b..be320760128f 100644
--- a/pkgs/by-name/so/sone/package.nix
+++ b/pkgs/by-name/so/sone/package.nix
@@ -26,16 +26,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sone";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitHub {
     owner = "lullabyX";
     repo = "sone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q3hBiM+ogOlYI/jomCFKQEEY0EHQj2Z0yL/ymJxCKfk=";
+    hash = "sha256-HBgW0lgd946l2eJuYI5+7TGUfp0MXpGPvKeDBHYi95E=";
   };
 
-  cargoHash = "sha256-AyggbNkpBbvH9/EV9GCS7a9NvRXtiZ5Lf4ox22fXP/s=";
+  cargoHash = "sha256-9T9DDKfCFFpGDYVknuzO7Dj3oGtKXyfdlDuWNn31cks=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
