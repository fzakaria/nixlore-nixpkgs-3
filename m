From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] frogatto: reformat
Date: Thu, 27 Dec 2018 20:45:26 +0000
Message-ID: <52989.patch.aad616e7c0ed@nixpkgs.nixlore.dev>
In-Reply-To: <52989@nixpkgs.nixlore.dev>
References: <52989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52989/commits/aad616e7c0ed6b101c37b5c391b6a1e76c26dcb5
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/frogatto/default.nix | 3 +--
 pkgs/games/frogatto/engine.nix  | 7 +++----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/frogatto/default.nix b/pkgs/games/frogatto/default.nix
index f86ca42b0047..126e87bfa137 100644
--- a/pkgs/games/frogatto/default.nix
+++ b/pkgs/games/frogatto/default.nix
@@ -1,5 +1,4 @@
-{ lib, buildEnv, stdenv, callPackage, makeWrapper, makeDesktopItem,
-}:
+{ lib, buildEnv, stdenv, callPackage, makeWrapper, makeDesktopItem }:
 
 let
   description = "Action-adventure game, starring a certain quixotic frog";
diff --git a/pkgs/games/frogatto/engine.nix b/pkgs/games/frogatto/engine.nix
index 5cb88455ca9f..2a12217158e1 100644
--- a/pkgs/games/frogatto/engine.nix
+++ b/pkgs/games/frogatto/engine.nix
@@ -1,7 +1,6 @@
-{ stdenv, fetchFromGitHub, bash, which,
-  boost, SDL2, SDL2_image, SDL2_mixer, SDL2_ttf,
-  glew, zlib, icu, pkgconfig, cairo, libvpx,
-}:
+{ stdenv, fetchFromGitHub, bash, which
+, boost, SDL2, SDL2_image, SDL2_mixer, SDL2_ttf
+, glew, zlib, icu, pkgconfig, cairo, libvpx }:
 
 stdenv.mkDerivation rec {
   pname = "anura-engine";
