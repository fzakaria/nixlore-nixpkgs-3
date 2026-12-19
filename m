From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papra: 26.7.1 -> 26.8.0
Date: Sat, 19 Dec 2026 10:37:46 +0000
Message-ID: <604601.patch.59545a1fb556@nixpkgs.nixlore.dev>
In-Reply-To: <604601@nixpkgs.nixlore.dev>
References: <604601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604601/commits/59545a1fb556b9435d14dedf1d759010448f222e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
index 7f213f840e34..5a638ab2e126 100644
--- a/pkgs/by-name/pa/papra/package.nix
+++ b/pkgs/by-name/pa/papra/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "papra";
-  version = "26.7.1";
+  version = "26.8.0";
 
   src = fetchFromGitHub {
     owner = "papra-hq";
     repo = "papra";
     tag = "@papra/app@${finalAttrs.version}";
-    hash = "sha256-LiGEo+aANVJdBnGDuU/2Iir8gSTYHcbCqAHPMnKvg8E=";
+    hash = "sha256-3hqYR0NuC8LK79+a73LvEZX8UU0IVqpOu2E/dubzkEM=";
   };
 
   pnpmWorkspaces = [
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm;
     fetcherVersion = 4;
-    hash = "sha256-iZIZFRjzeLUSKneyGwX++IUDgIZ079JgNo74RcHh/4E=";
+    hash = "sha256-WP15wPkmUI1CL6dp2FAfrGUNTLpQqnCI9ib507fWU0s=";
   };
 
   nativeBuildInputs = [
