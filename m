From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_09/11]_networkmanagerapplet:_1.8.6_=E2=86=92_1.8.10?=
Date: Wed, 07 Mar 2018 05:30:53 +0000
Message-ID: <36404.patch.13a8e72b01ff@nixpkgs.nixlore.dev>
In-Reply-To: <36404@nixpkgs.nixlore.dev>
References: <36404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36404/commits/13a8e72b01ff5a6e32000e85bab5fac64cf534c5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/network-manager-applet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/network-manager-applet/default.nix b/pkgs/tools/networking/network-manager-applet/default.nix
index b2640743daf8..578505f1e247 100644
--- a/pkgs/tools/networking/network-manager-applet/default.nix
+++ b/pkgs/tools/networking/network-manager-applet/default.nix
@@ -6,13 +6,13 @@
 
 let
   pname   = "network-manager-applet";
-  version = "1.8.6";
+  version = "1.8.10";
 in stdenv.mkDerivation rec {
   name    = "${pname}-${version}";
 
   src = fetchurl {
     url    = "mirror://gnome/sources/${pname}/${stdenv.lib.versions.majorMinor version}/${name}.tar.xz";
-    sha256 = "0c4wxwxpa7wlskvnqaqfa7mmc0c6a2pj7jcvymcchjnq4wn9wx01";
+    sha256 = "1hy9ni2rwpy68h7jhn5lm2s1zm1vjchfy8lwj8fpm7xlx3x4pp0a";
   };
 
   configureFlags = [
