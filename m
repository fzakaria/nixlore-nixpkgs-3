From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rayfish: 0.5.21 -> 0.5.23
Date: Sat, 19 Dec 2026 09:53:45 +0000
Message-ID: <604587.patch.d6dabcc1e523@nixpkgs.nixlore.dev>
In-Reply-To: <604587@nixpkgs.nixlore.dev>
References: <604587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604587/commits/d6dabcc1e5237db10e13b382d39cc9b2e16eb443
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rayfish/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rayfish/package.nix b/pkgs/by-name/ra/rayfish/package.nix
index b60a1187740e..671ed3fb40b7 100644
--- a/pkgs/by-name/ra/rayfish/package.nix
+++ b/pkgs/by-name/ra/rayfish/package.nix
@@ -9,15 +9,15 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rayfish";
-  version = "0.5.21";
+  version = "0.5.23";
 
   src = fetchFromGitHub {
     owner = "rayfish";
     repo = "rayfish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1RjZV8+xTAJQtzdULvx5mD6EwfBgtv/q4beWVVQVfjY=";
+    hash = "sha256-3/Uzwhvv2gHMepiWRY4cilvOj02d+XDkfUvSutCCaT0=";
   };
-  cargoHash = "sha256-Vj1ofUVQCPtBFnEGCdU696ASDv7eZihEuvQdEJ9aMD4=";
+  cargoHash = "sha256-cp0x/byiBrcXvIabZ86Ufa+LThkSLJtSQ0Fk5r62qkA=";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
