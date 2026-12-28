From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluidsynth: 2.6.3 -> 2.6.4
Date: Mon, 28 Dec 2026 03:34:46 +0000
Message-ID: <608330.patch.5befa236f43d@nixpkgs.nixlore.dev>
In-Reply-To: <608330@nixpkgs.nixlore.dev>
References: <608330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608330/commits/5befa236f43dac44cc17bcb4d6c1cdb50c0c5b16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FluidSynth/fluidsynth/releases/tag/v2.6.4

Diff: https://github.com/FluidSynth/fluidsynth/compare/v2.6.3...v2.6.4
(cherry picked from commit 05d751045c76eb3183b9a9041df9f7d4c2263291)
---
 pkgs/by-name/fl/fluidsynth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index f1e0cbede521..0e666cc85777 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -33,7 +33,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluidsynth";
-  version = "2.6.3";
+  version = "2.6.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "FluidSynth";
     repo = "fluidsynth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k2KY7BWOX4b1agVfINmbbj5ENnH+KJ1U/gN8kYYPX5U=";
+    hash = "sha256-a9nWKUNjiODvzNpJEhz8isZSZcaCItJq/luj9CcjEso=";
     fetchSubmodules = true;
     postFetch = "rm -rf $out/test/manual"; # ~450 MB of manual test data
   };
