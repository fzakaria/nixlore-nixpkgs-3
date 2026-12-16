From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setxkbmap: 1.3.4 -> 1.3.5
Date: Wed, 16 Dec 2026 18:58:22 +0000
Message-ID: <603345.patch.09c9e13174ba@nixpkgs.nixlore.dev>
In-Reply-To: <603345@nixpkgs.nixlore.dev>
References: <603345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603345/commits/09c9e13174ba9abeea720959c767c63cd10e6c0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setxkbmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/setxkbmap/package.nix b/pkgs/by-name/se/setxkbmap/package.nix
index eaff32110fd3..4bb7f9c02a4a 100644
--- a/pkgs/by-name/se/setxkbmap/package.nix
+++ b/pkgs/by-name/se/setxkbmap/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "setxkbmap";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "setxkbmap";
     tag = "setxkbmap-${finalAttrs.version}";
-    hash = "sha256-eEh1rifV+XY5RuKbA3Rgn9vmQPnyWvSae/m5lZA3FGE=";
+    hash = "sha256-KH9AHiPL6OqsYjRUga8pkzKee/sG3dwNF3e8VXMx6Es=";
   };
 
   strictDeps = true;
