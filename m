From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/88] framework-settings: 1.0.0 -> 1.1.0
Date: Sun, 04 Oct 2026 18:43:49 +0000
Message-ID: <570239.patch.754fd85a5f1f@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/754fd85a5f1f84d72ce2cc5fb139fb93a16acd8a
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 2 +-
 pkgs/by-name/fr/framework-settings/package.nix    | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
index 90b6ea0e7417..aa05823746ce 100644
--- a/pkgs/by-name/fr/framework-settings/frameworkd.nix
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage {
   __structuredAttrs = true;
   strictDeps = true;
 
-  cargoHash = "sha256-9ij55dKL6GAcSB+Dh5GsorjF5GWYvdeF1FHMKmT3R+8=";
+  cargoHash = "sha256-E0VWW/43c/qT/bYUjputx03w5vdl7cM4XM3+/LdjSbI=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
index 07750757a26d..d15f0fbda4cd 100644
--- a/pkgs/by-name/fr/framework-settings/package.nix
+++ b/pkgs/by-name/fr/framework-settings/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "framework-settings";
-  version = "1.0.0";
+  version = "1.1.0";
   dontWrapQtApps = !withGui;
 
   src = fetchFromGitHub {
     owner = "flamingspaz";
     repo = "framework-settings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HreJQwrk1g6KpA6NTeIEph6ijHNd3jqov1wV2Vb7uh8=";
+    hash = "sha256-PT16m6qaNsqelpAjKGDgI5BekYbYiqoXu2xeBfhm9y8=";
   };
 
   __structuredAttrs = true;
