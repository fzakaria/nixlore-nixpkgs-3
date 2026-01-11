From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] rustls-ffi: 0.15.7 -> 0.15.8
Date: Sun, 11 Jan 2026 05:18:37 +0000
Message-ID: <478929.patch.75580bd98106@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/75580bd9810699bc1441241142968304f0e8a338
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the upstream changelog for more detail:
  https://github.com/rustls/rustls-ffi/releases/tag/v0.15.8
---
 pkgs/by-name/ru/rustls-ffi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
index d8f92c8c622f..629c29b95e59 100644
--- a/pkgs/by-name/ru/rustls-ffi/package.nix
+++ b/pkgs/by-name/ru/rustls-ffi/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustls-ffi";
-  version = "0.15.7";
+  version = "0.15.8";
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "rustls-ffi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HwcK6av6LKZ34QK41izBXGrGS3p5E819yw4TUuqdHEo=";
+    hash = "sha256-oAROy4ntKN21FRHySOyxrBdkHeaD0EcL6gfe+DoUUuM=";
   };
 
-  cargoHash = "sha256-kzAvxC1YAlzXJD0ku99ASJ7wbBJ3dI/d8h7VIT+vBSo=";
+  cargoHash = "sha256-XOHePa8HACYOe81flIaW8ctAsjWwkYqOuzpKfGPjspI=";
 
   buildInputs = [
     aws-lc
