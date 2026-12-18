From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prettier: 3.10.1 -> 3.10.3
Date: Fri, 18 Dec 2026 20:00:49 +0000
Message-ID: <604376.patch.a26eb9308d91@nixpkgs.nixlore.dev>
In-Reply-To: <604376@nixpkgs.nixlore.dev>
References: <604376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604376/commits/a26eb9308d910cc8718b899ac5466dc63c0f128d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218200049.1pMfQAlFLJODGhIZKTZ7mAfCsxEyN4SDajCg32_SZRg@z>

---
 pkgs/by-name/pr/prettier/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 6bfa5f0c31d7..3d17c81e2aec 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -75,7 +75,7 @@ let
         pathAbsoluteFallback -> ${pathAbsoluteFallback}
       '' throw "${plugin.pname}: does not provide parse-able entry point";
 
-  yarnHash = "sha256-ajQyBhLRBuU53PCbad0bEeVO+kJlg0OpfkPsXX5RtJ8=";
+  yarnHash = "sha256-ikin4q+SYWw0RRximJtOGCO3khVT8NvLEoIeVazrt+I=";
 
   prettier-oxc-wasm-parser = stdenv.mkDerivation (finalAttrs: {
     pname = "binding-wasm32-wasi";
@@ -135,7 +135,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prettier";
-  version = "3.10.1";
+  version = "3.10.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -144,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "prettier";
     repo = "prettier";
     tag = finalAttrs.version;
-    hash = "sha256-ZL5qQU7TGGChzHYPSwYbUlhRGu+TTcD/NwHkXuI4mPI=";
+    hash = "sha256-lN/kvRxOIcEOU6PdserSDkQhpkQIWR7eDA3UOO8uUTE=";
   };
 
   missingHashes = ./missing-hashes.json;
