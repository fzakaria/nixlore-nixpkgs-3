From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome3.gjs: 1.53.3 -> 1.53.4
Date: Wed, 18 Jul 2018 21:08:19 +0000
Message-ID: <43768.patch.c076e01e0e05@nixpkgs.nixlore.dev>
In-Reply-To: <43768@nixpkgs.nixlore.dev>
References: <43768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43768/commits/c076e01e0e05d7cf754375dd9be71866ab795b7d
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/gjs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/core/gjs/default.nix b/pkgs/desktops/gnome-3/core/gjs/default.nix
index c4710bd69216..16be41c39423 100644
--- a/pkgs/desktops/gnome-3/core/gjs/default.nix
+++ b/pkgs/desktops/gnome-3/core/gjs/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   name = "gjs-${version}";
-  version = "1.53.3";
+  version = "1.53.4";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gjs/${gnome3.versionBranch version}/${name}.tar.xz";
-    sha256 = "12abmzjiankvfzqsz8iw4cvm4k36id1i00i644m05nwngpb9fxlk";
+    sha256 = "0mrs1bbvmcm9sl1jis53shcbcybh0p3ycj9wcms2qqx3xqlj6xn1";
   };
 
   passthru = {
