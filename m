From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-mahjongg: 51.1 -> 51.2
Date: Wed, 23 Dec 2026 14:57:27 +0000
Message-ID: <606506.patch.472addec2ca4@nixpkgs.nixlore.dev>
In-Reply-To: <606506@nixpkgs.nixlore.dev>
References: <606506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606506/commits/472addec2ca42236642ea994cd8925b60e65960d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/GNOME/gnome-mahjongg/-/raw/51.2/NEWS

diff: https://gitlab.gnome.org/GNOME/gnome-mahjongg/-/compare/51.1...51.2?
(cherry picked from commit edbc055bbb387ed993fcf0bfede0793f05469117)
---
 pkgs/by-name/gn/gnome-mahjongg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
index 657ddf06e938..06e06cdcf4e0 100644
--- a/pkgs/by-name/gn/gnome-mahjongg/package.nix
+++ b/pkgs/by-name/gn/gnome-mahjongg/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-mahjongg";
-  version = "51.1";
+  version = "51.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-mahjongg/${lib.versions.major finalAttrs.version}/gnome-mahjongg-${finalAttrs.version}.tar.xz";
-    hash = "sha256-LvmhzSRtjMyczSf6Q1+XKoHe+c8+zMTIgMu4kp/7iCE=";
+    hash = "sha256-Ne34K5VQQVN+vGq//CvM0jeApdNPxQvEuMLRNTV5IeQ=";
   };
 
   nativeBuildInputs = [
