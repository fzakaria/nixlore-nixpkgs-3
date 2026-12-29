From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] gnome-user-docs: 51.0 -> 51.2
Date: Tue, 29 Dec 2026 22:18:25 +0000
Message-ID: <609170.patch.7b54469f8199@nixpkgs.nixlore.dev>
In-Reply-To: <609170@nixpkgs.nixlore.dev>
References: <609170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609170/commits/7b54469f81991128e941ea1e90894f5e9024b9a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-user-docs/-/compare/51.0...51.2

(cherry picked from commit a1cc2a3f9af7fbacd566ad43cfeaf63e192219ac)
---
 pkgs/by-name/gn/gnome-user-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-user-docs/package.nix b/pkgs/by-name/gn/gnome-user-docs/package.nix
index d576e93e4be7..faede4502dd0 100644
--- a/pkgs/by-name/gn/gnome-user-docs/package.nix
+++ b/pkgs/by-name/gn/gnome-user-docs/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-user-docs";
-  version = "51.0";
+  version = "51.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-user-docs/${lib.versions.major finalAttrs.version}/gnome-user-docs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-vz69f6HacGF4hLBzkt6NYFMFz+9xwuiDdJywj/DWp9E=";
+    hash = "sha256-B+VBeW5a7SmrOPIu3E4IX3gCX2wU91yHZHJtvf+ql6E=";
   };
 
   strictDeps = true;
