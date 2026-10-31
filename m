From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/29] ski: 0.7.11 -> 0.7.12
Date: Sat, 31 Oct 2026 20:47:12 +0000
Message-ID: <581531.patch.c35da9644cd3@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/c35da9644cd37882236fe17aa5be4931ad0bfa61
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204712.4q3CwhHY9YDnBf-jyfTcg7SPKBR_Fvwu1v-8_q1F3bc@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index dc722b8e05ba..a7481dd87c26 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.11";
+  version = "0.7.12";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vn25ZiACUTBetP8dlpMoxPYlNiRyDFIPQorZtdggxvM=";
+    hash = "sha256-x25vlm4UKjg0NF5D/LY7uonyPY9/Agb+IuW7lo0quLg=";
   };
 
-  cargoHash = "sha256-H8hscfompV+6Sj5dZlZqKFQF5zto6xAyEqUROHMyLeM=";
+  cargoHash = "sha256-j2py4b27fPzk1kaXpJO4vGjPfgZAz2cZUwlSSUhg7bM=";
 
   nativeBuildInputs = [
     pkg-config
