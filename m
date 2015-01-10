From: "Ben Moseley" <ben@borde.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrading Riemann 0.26 -> 0.27
Date: Sat, 10 Jan 2015 15:49:37 +0000
Message-ID: <5693.patch.b7d72dbf5bbb@nixpkgs.nixlore.dev>
In-Reply-To: <5693@nixpkgs.nixlore.dev>
References: <5693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5693/commits/b7d72dbf5bbbdacbb810518cfe2ab2fbd1ca9074
X-GitHub-Login: benmos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/riemann/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/riemann/default.nix b/pkgs/servers/monitoring/riemann/default.nix
index 95b433abbf5c..7a4a053d4ae9 100644
--- a/pkgs/servers/monitoring/riemann/default.nix
+++ b/pkgs/servers/monitoring/riemann/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "riemann-${version}";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchurl {
     url = "http://aphyr.com/riemann/${name}.tar.bz2";
-    sha256 = "1m1vkvdcpcc93ipzpdlq0lig81yw172qfiqbxlrbjyb0x6j1984d";
+    sha256 = "1hnjikm24jlfi5qav7gam078k5gynca36xbxr3b3lbhw17kyknwg";
   };
 
   phases = [ "unpackPhase" "installPhase" ];
