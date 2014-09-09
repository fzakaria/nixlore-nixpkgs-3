From: "Danyil Bohdan" <danyil.bohdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jimtcl: add dbohdan as maintainer
Date: Tue, 09 Sep 2014 11:24:52 +0000
Message-ID: <4008.patch.2a89610d9a82@nixpkgs.nixlore.dev>
In-Reply-To: <4008@nixpkgs.nixlore.dev>
References: <4008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4008/commits/2a89610d9a829762f59f790d8f83ec586df684a5
X-GitHub-Login: dbohdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                              | 1 +
 pkgs/development/interpreters/jimtcl/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index c52b66380399..03947d093e9a 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -41,6 +41,7 @@
   cstrahan = "Charles Strahan <charles.c.strahan@gmail.com>";
   DamienCassou = "Damien Cassou <damien.cassou@gmail.com>";
   DerGuteMoritz = "Moritz Heidkamp <moritz@twoticketsplease.de>";
+  dbohdan = "Danyil Bohdan <danyil.bohdan@gmail.com>";
   doublec = "Chris Double <chris.double@double.co.nz>";
   ederoyd46 = "Matthew Brown <matt@ederoyd.co.uk>";
   edwtjo = "Edward Tjörnhammar <ed@cflags.cc>";
diff --git a/pkgs/development/interpreters/jimtcl/default.nix b/pkgs/development/interpreters/jimtcl/default.nix
index 896aafdab87f..a6b8478b5e20 100644
--- a/pkgs/development/interpreters/jimtcl/default.nix
+++ b/pkgs/development/interpreters/jimtcl/default.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation {
     homepage = http://jim.tcl.tk/;
     license = stdenv.lib.licenses.bsd2;
     platforms = stdenv.lib.platforms.all;
+    maintainers = with stdenv.lib.maintainers; [ dbohdan ];
   };
 }
