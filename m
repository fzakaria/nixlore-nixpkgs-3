From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustls-ffi: 0.15.7 -> 0.15.8
Date: Sun, 20 Dec 2026 21:14:58 +0000
Message-ID: <605217.patch.731747cbe193@nixpkgs.nixlore.dev>
In-Reply-To: <605217@nixpkgs.nixlore.dev>
References: <605217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605217/commits/731747cbe19306d65313b933a8f914b8c2289aff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the upstream changelog for more detail:
  https://github.com/rustls/rustls-ffi/releases/tag/v0.15.8

(cherry picked from commit b17ed9c20c16a49daceb92c740842c421d9a7895)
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
