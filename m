From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tombi: 1.11.4 -> 1.12.1
Date: Sat, 19 Dec 2026 12:47:45 +0000
Message-ID: <604634.patch.3bbe90a9f835@nixpkgs.nixlore.dev>
In-Reply-To: <604634@nixpkgs.nixlore.dev>
References: <604634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604634/commits/3bbe90a9f835bd20f74ac545ea2ea9025a5209bd
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tombi-toml/tombi/compare/v1.11.4...v1.12.1
---
 pkgs/by-name/to/tombi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index b2c75714fc81..4f4c7a5903b8 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tombi";
-  version = "1.11.4";
+  version = "1.12.1";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tombi-toml";
     repo = "tombi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1cffTgZWjr4At/iaJTamncxuuzqKcoxYy1Bk0kj7KXA=";
+    hash = "sha256-tuXTqGIDw1V+61aFOUCTZyNkEG8OgbGpLxZnzzq7Xh4=";
   };
 
   # Tests relies on the presence of network
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package"
     "tombi-cli"
   ];
-  cargoHash = "sha256-eG8j+qYYKoe700ynlECITuuek466c6dCwKI+d9xXMlI=";
+  cargoHash = "sha256-12EssIg614whrXQc1plvNBBKHuZdlzq8yNbZ0dUyaSE=";
 
   postPatch = ''
     substituteInPlace Cargo.toml \
