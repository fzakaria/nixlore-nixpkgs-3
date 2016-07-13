From: "Anders Lundstedt" <git@anderslundstedt.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerotierone: 1.1.6 -> 1.1.12
Date: Wed, 13 Jul 2016 22:47:47 +0000
Message-ID: <16933.patch.c84c4363b1c6@nixpkgs.nixlore.dev>
In-Reply-To: <16933@nixpkgs.nixlore.dev>
References: <16933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16933/commits/c84c4363b1c693ff28df1d64940c44ac67ab8060
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zerotierone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
index 29d131b509bd..50b4f27c8adc 100644
--- a/pkgs/tools/networking/zerotierone/default.nix
+++ b/pkgs/tools/networking/zerotierone/default.nix
@@ -3,12 +3,12 @@
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
-  version = "1.1.6";
+  version = "1.1.12";
   name = "zerotierone";
 
   src = fetchurl {
     url = "https://github.com/zerotier/ZeroTierOne/archive/${version}.tar.gz";
-    sha256 = "1bl8dppaqydsd1qf9pk3bp16amkwjxyqh1gvm62ys2a0m4c529ks";
+    sha256 = "95258398c81f3515d7bf2a0ba0cce6c10af3dbdde4bbbf6115be6fd9eb325156";
   };
 
   preConfigure = ''
