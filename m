From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] ski: 0.7.2 -> 0.7.3
Date: Sat, 31 Oct 2026 20:47:03 +0000
Message-ID: <581531.patch.7e56794e3606@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/7e56794e36069f863df50cc1451c68cb2b737d4c
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204703.0blS15NDe-HhwM1ecPsAO8cQqnr3NIPhwKGh0JanQCw@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 7e01d54cbd3a..d95b05afb9cc 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.2";
+  version = "0.7.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h/uu1jEFvH7A/Q+ZXqDJ+6I7FlaQ7UqKJ9+b3UuhG/Y=";
+    hash = "sha256-1CrApxGt918DKGKYDgqfaMg6y7fBHkrAKtR5MZzUKwo=";
   };
 
-  cargoHash = "sha256-cig5suU7kZE4PntVFglWvTCau8gS/616HJe/POuha4E=";
+  cargoHash = "sha256-fxK7dpzO3E8JAA4irltfuKBv5J/TjaUoYcUftTA0Jy4=";
 
   nativeBuildInputs = [
     pkg-config
