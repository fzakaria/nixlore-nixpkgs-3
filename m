From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esbuild: 0.27.2 -> 0.28.2
Date: Sun, 27 Dec 2026 01:44:20 +0000
Message-ID: <607847.patch.7bc07d182ab0@nixpkgs.nixlore.dev>
In-Reply-To: <607847@nixpkgs.nixlore.dev>
References: <607847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607847/commits/7bc07d182ab08a5d391c2c62f3640c1704716dde
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/evanw/esbuild/compare/v0.27.2...v0.28.2

Changelog: https://github.com/evanw/esbuild/blob/v0.28.2/CHANGELOG.md
---
 pkgs/by-name/es/esbuild/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esbuild/package.nix b/pkgs/by-name/es/esbuild/package.nix
index be6532ee3f82..d9fc9c1943d1 100644
--- a/pkgs/by-name/es/esbuild/package.nix
+++ b/pkgs/by-name/es/esbuild/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule rec {
   pname = "esbuild";
-  version = "0.27.2";
+  version = "0.28.2";
 
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ buildGoModule rec {
     owner = "evanw";
     repo = "esbuild";
     rev = "v${version}";
-    hash = "sha256-JbJB3F1NQlmA5d0rdsLm4RVD24OPdV4QXpxW8VWbESA=";
+    hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
   };
 
   vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
