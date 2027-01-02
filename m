From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-text-editor: 51.0 -> 51.1
Date: Sat, 02 Jan 2027 07:43:50 +0000
Message-ID: <610474.patch.54079115477a@nixpkgs.nixlore.dev>
In-Reply-To: <610474@nixpkgs.nixlore.dev>
References: <610474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610474/commits/54079115477a071f8a79c7924536d78c94b52803
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.gnome.org/GNOME/gnome-text-editor/-/blob/51.1/NEWS?ref_type=tags
---
 pkgs/by-name/gn/gnome-text-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-text-editor/package.nix b/pkgs/by-name/gn/gnome-text-editor/package.nix
index 13e67aca39aa..bf80c74591d2 100644
--- a/pkgs/by-name/gn/gnome-text-editor/package.nix
+++ b/pkgs/by-name/gn/gnome-text-editor/package.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-text-editor";
-  version = "51.0";
+  version = "51.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-text-editor/${lib.versions.major finalAttrs.version}/gnome-text-editor-${finalAttrs.version}.tar.xz";
-    hash = "sha256-K3bm2hUGNGxUs2uho67tzSj0y31qh5PSF/IJRWyS3Uw=";
+    hash = "sha256-Fs6RHEU/nrfYgWR9FG9K7g00/nmWTTbEGYmblk+zN/Y=";
   };
 
   nativeBuildInputs = [
