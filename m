From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esbuild: 0.27.2 -> 0.28.2
Date: Sun, 27 Dec 2026 01:44:20 +0000
Message-ID: <607847.patch.e3175a89f096@nixpkgs.nixlore.dev>
In-Reply-To: <607847@nixpkgs.nixlore.dev>
References: <607847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607847/commits/e3175a89f096efd8e50db7a454b31b5cbe582bdd
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/evanw/esbuild/compare/v0.27.2...v0.28.2

Changelog: https://github.com/evanw/esbuild/blob/v0.28.2/CHANGELOG.md
---
 doc/release-notes/rl-2705.section.md | 3 +++
 pkgs/by-name/es/esbuild/package.nix  | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index a656aef9c5bc..a9b29f3bf9d9 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -17,6 +17,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `esbuild` has been updated from `0.27.2` to `0.28.2`. Upstream marks `0.28.0` as a breaking
+  change release; see the [changelog](https://github.com/evanw/esbuild/blob/v0.28.2/CHANGELOG.md).
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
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
