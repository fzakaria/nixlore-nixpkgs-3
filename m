From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] showtime: 50.0 -> 50.1.1
Date: Thu, 10 Dec 2026 21:53:23 +0000
Message-ID: <600515.patch.62f00e58c066@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/62f00e58c0661d2d5ea56022fb9e616434b8b442
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215323.X5NZoYloUnWuGVLyNHnS1v6gievJOXPaTGw-Q1lnQCg@z>

https://gitlab.gnome.org/GNOME/showtime/-/compare/50.0...50.1.1
---
 pkgs/by-name/sh/showtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
index 7854618c8437..f8e9f316b40a 100644
--- a/pkgs/by-name/sh/showtime/package.nix
+++ b/pkgs/by-name/sh/showtime/package.nix
@@ -19,12 +19,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "showtime";
-  version = "50.0";
+  version = "50.1.1";
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://gnome/sources/showtime/${lib.versions.major finalAttrs.version}/showtime-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Q5nJ+n9h5ZhCQuJ5rNFRm+7CRrmKZ21EpLKrlOnuywE=";
+    hash = "sha256-aRgiLvLoI+4GuLY0k+nBYxfwG4+1IUjfquveFEQ7Tr4=";
   };
 
   depsBuildBuild = [
