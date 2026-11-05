From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] nightjar: 8.1.7 -> 8.2.0
Date: Thu, 05 Nov 2026 21:31:34 +0000
Message-ID: <583792.patch.9b56c54d93b5@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/9b56c54d93b5148d8d558426b7ea1410e84b81c1
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/RamazanKara/nightjar/releases/tag/v8.2.0
Diff: https://github.com/RamazanKara/nightjar/compare/v8.1.7...v8.2.0
---
 pkgs/by-name/ni/nightjar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nightjar/package.nix b/pkgs/by-name/ni/nightjar/package.nix
index 0f0b91b26dd0..a2c618c2c1a6 100644
--- a/pkgs/by-name/ni/nightjar/package.nix
+++ b/pkgs/by-name/ni/nightjar/package.nix
@@ -74,7 +74,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nightjar";
-  version = "8.1.7";
+  version = "8.2.0";
 
   __structuredAttrs = true;
 
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "RamazanKara";
     repo = "nightjar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b33PA9Mz23y7aG5T2QPVkEb5MgZPjtko3AkwJO0ewAQ=";
+    hash = "sha256-SwUKrZ7C1EZv0Nus6IJ3gfnbDtm+gzZJnW1RspSgrM8=";
     # patched SDL, can't use sdl3 from nixpkgs
     fetchSubmodules = true;
   };
@@ -130,7 +130,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ dlopenLibs;
 
-  cargoHash = "sha256-/jvuEymnDXSYe9g1KZTjNynw/Jd1MtoDrOYZueg6j5M=";
+  cargoHash = "sha256-GTpkHk7wPqFuAnnHuHCawDJze0EkESZX6U5wZoMPwYU=";
 
   nativeCheckInputs = [
     util-linux
