From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] lon: 1.0.0 -> 1.1.0
Date: Sat, 21 Nov 2026 12:32:20 +0000
Message-ID: <591265.patch.1a0beb2ce209@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/1a0beb2ce209501590d03dfb861876a48082807f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nikstur/lon/blob/1.1.0/CHANGELOG.md
---
 pkgs/by-name/lo/lon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
index 562b019f4b30..b8476063fa66 100644
--- a/pkgs/by-name/lo/lon/package.nix
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -15,18 +15,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lon";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "nikstur";
     repo = "lon";
     tag = finalAttrs.version;
-    hash = "sha256-rNQ3RuTYu7gM/pmchuvb/xNeRo/m82M4iZq2g89r3UA=";
+    hash = "sha256-wiZ3RcuBYnmyFBhoh//aQw7/7O4sRAhg449F5gDvTQA=";
   };
 
   sourceRoot = "source/rust/lon";
 
-  cargoHash = "sha256-mbGMStrC2GRMpL0+yr5WpLLZRT+vNDwjufymoRZwuIk=";
+  cargoHash = "sha256-G1RhLCHlUZJBXgiV2hKYzJjFmGJ9HDtMRhsQdc7/sMU=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
