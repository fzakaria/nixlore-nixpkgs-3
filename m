From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud: 7.0.5 -> 8.1.0
Date: Sat, 11 Jul 2015 08:38:28 +0000
Message-ID: <8740.patch.f3334c2b0bd6@nixpkgs.nixlore.dev>
In-Reply-To: <8740@nixpkgs.nixlore.dev>
References: <8740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8740/commits/f3334c2b0bd64a07e6cc34142df16aeb7da56b09
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/owncloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/owncloud/default.nix b/pkgs/servers/owncloud/default.nix
index 449eee556c1c..64f9f9b408e7 100644
--- a/pkgs/servers/owncloud/default.nix
+++ b/pkgs/servers/owncloud/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
 stdenv.mkDerivation rec {
   name= "owncloud-${version}";
-  version = "7.0.5";
+  version = "8.1.0";
 
   src = fetchurl {
     url = "https://download.owncloud.org/community/${name}.tar.bz2";
-    sha256 = "1j21b7ljvbhni9l0b1cpzlhsjy36scyas1l1j222mqdg2srfsi9y";
+    sha256 = "1vkly4xv1wdswvjss8pr6vxvfrmvsk663r6xpygwm0vh7lxqsc1x";
   };
 
   installPhase =
