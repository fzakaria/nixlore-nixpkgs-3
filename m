From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] ski: 0.7.10 -> 0.7.11
Date: Sat, 31 Oct 2026 20:47:11 +0000
Message-ID: <581531.patch.c58c62043c20@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/c58c62043c2071b4ebb41e1ee91cfc4ae3c25838
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204711.HR4ZPL4bOkXgM6oMEjOKgeO6OfqaIsVwD7YUVEIdmZ0@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index e55c5bf9c31b..dc722b8e05ba 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.10";
+  version = "0.7.11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zssPBpdglXqqrkDa/eoz0zYxfZxwk74tvFANQQI6hFA=";
+    hash = "sha256-Vn25ZiACUTBetP8dlpMoxPYlNiRyDFIPQorZtdggxvM=";
   };
 
-  cargoHash = "sha256-ObzebTzIUZBVEaeYNLhRwqlLSKjm+qpyGp3P/t5sYE4=";
+  cargoHash = "sha256-H8hscfompV+6Sj5dZlZqKFQF5zto6xAyEqUROHMyLeM=";
 
   nativeBuildInputs = [
     pkg-config
