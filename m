From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] GNOME3: bump atk version
Date: Thu, 21 Feb 2013 21:47:33 +0000
Message-ID: <331.patch.049c38a9a292@nixpkgs.nixlore.dev>
In-Reply-To: <331@nixpkgs.nixlore.dev>
References: <331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331/commits/049c38a9a292376d9c99628015d1adc609ac347e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/atk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/atk/default.nix b/pkgs/desktops/gnome-3/core/atk/default.nix
index 98ff11cd12e4..62c610de565c 100644
--- a/pkgs/desktops/gnome-3/core/atk/default.nix
+++ b/pkgs/desktops/gnome-3/core/atk/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   versionMajor = "2.5";
-  versionMinor = "3";
+  versionMinor = "4";
   name = "atk-${versionMajor}.${versionMinor}";
 
   src = fetchurl {
     url = "mirror://gnome/sources/atk/${versionMajor}/atk-${versionMajor}.${versionMinor}.tar.xz";
-    sha256 = "04v3hzdgp2cajpgkbgr36wlxcdbpzzywyl6g2fhhyjgm9vrqw4dc";
+    sha256 = "1asaq6y9cdnmji5czl9xj4cp86w9d7g78sa7ya5k6gslqj76svdg";
   };
 
   buildNativeInputs = [ pkgconfig perl ];
