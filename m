From: "MGregoire" <gregoire@martinache.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunar: 1.7.10 -> 1.8.2
Date: Mon, 03 Dec 2018 10:45:59 +0000
Message-ID: <51438.patch.65b84cd15d3e@nixpkgs.nixlore.dev>
In-Reply-To: <51438@nixpkgs.nixlore.dev>
References: <51438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51438/commits/65b84cd15d3e46e9055e4118ea6c907169c5b18d
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/thunar-build.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/xfce/core/thunar-build.nix b/pkgs/desktops/xfce/core/thunar-build.nix
index 0b606ee5fdd7..69dd4d18de4b 100644
--- a/pkgs/desktops/xfce/core/thunar-build.nix
+++ b/pkgs/desktops/xfce/core/thunar-build.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation rec {
   p_name  = "thunar";
-  ver_maj = "1.6";
-  ver_min = "10";
+  ver_maj = "1.8";
+  ver_min = "2";
 
   src = fetchurl {
     url = "mirror://xfce/src/xfce/${p_name}/${ver_maj}/Thunar-${ver_maj}.${ver_min}.tar.bz2";
-    sha256 = "7e9d24067268900e5e44d3325e60a1a2b2f8f556ec238ec12574fbea15fdee8a";
+    sha256 = "1fh6nn3ndpgmh9iawv49ppay0kbvic9mz2k2wqr8aha3lk428sm4";
   };
 
   name = "${p_name}-build-${ver_maj}.${ver_min}";
