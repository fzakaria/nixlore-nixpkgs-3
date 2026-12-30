From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] radicle-node-unstable: 1.12.0-rc.4 -> 1.12.0
Date: Wed, 30 Dec 2026 23:20:34 +0000
Message-ID: <609611.patch.c7a696b2c794@nixpkgs.nixlore.dev>
In-Reply-To: <609611@nixpkgs.nixlore.dev>
References: <609611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609611/commits/c7a696b2c794ae1a0e7fe9b5fc1b1f8d511f19fd
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z3gqcJUoA1n9HaHKufZs5FCSGazv5/tree/CHANGELOG.md

(cherry picked from commit b279294ac6571390c5e3299cb492c1210cf4a9f0)
---
 pkgs/by-name/ra/radicle-node-unstable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node-unstable/package.nix b/pkgs/by-name/ra/radicle-node-unstable/package.nix
index 0e3d27a7da53..a629bc967d74 100644
--- a/pkgs/by-name/ra/radicle-node-unstable/package.nix
+++ b/pkgs/by-name/ra/radicle-node-unstable/package.nix
@@ -1,8 +1,8 @@
 { radicle-node }:
 
 radicle-node.override {
-  version = "1.12.0-rc.4";
-  srcHash = "sha256-Ua8RiIAoUGBjGPp1mzxLG5tXg2oqO5K/s3HPoApXKdk=";
+  version = "1.12.0";
+  srcHash = "sha256-hImYypRo+H3b5yqyvXPjBbZarmafm/Qo8LxgbJvhcLc=";
   cargoHash = "sha256-mxzNhildfyht1r2arIm8g3AhB/BLHFS2F6htaFGuH9E=";
   updateScriptExtraArgs = [
     "--version=unstable"
