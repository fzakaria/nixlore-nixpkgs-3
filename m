From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Accept corrected spelling
Date: Wed, 05 Dec 2018 12:03:47 +0000
Message-ID: <51564.patch.108263b1959b@nixpkgs.nixlore.dev>
In-Reply-To: <51564@nixpkgs.nixlore.dev>
References: <51564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51564/commits/108263b1959b01cddbddca12f393ed32da3ad358
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/applications/editors/javafx-scene-builder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/javafx-scene-builder/default.nix b/pkgs/applications/editors/javafx-scene-builder/default.nix
index 0d7a644f8e43..910d461e12e5 100644
--- a/pkgs/applications/editors/javafx-scene-builder/default.nix
+++ b/pkgs/applications/editors/javafx-scene-builder/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     name = "javafx_scenebuilder-${version}-linux-x64.tar.gz";
       sha256 = "0b66wxrg9n6i0ysvl4n07kj1d5zqk32vywxrvdn3spykn8pxixj4";
     message = ''
-      SceneBuilder cannot be downloaded without license acception.
+      SceneBuilder cannot be downloaded without accepting a license.
       1. Download a copy from https://www.oracle.com/technetwork/java/javase/downloads/javafxscenebuilder-1x-archive-2199384.html
       2. In a shell, execute:
          nix-prefetch-url file:///path/to/javafx_scenebuilder-2_0-linux-x64.tar.gz
