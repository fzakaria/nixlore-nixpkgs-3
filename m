From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxappearance: 0.5.5 -> 0.6.1
Date: Sun, 13 Sep 2015 22:04:51 +0000
Message-ID: <9845.patch.1f28d298316c@nixpkgs.nixlore.dev>
In-Reply-To: <9845@nixpkgs.nixlore.dev>
References: <9845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9845/commits/1f28d298316cdd0cd4e6576c10706a915a4bd59f
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No changelog found. Built and run successfully.
---
 pkgs/applications/misc/lxappearance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/lxappearance/default.nix b/pkgs/applications/misc/lxappearance/default.nix
index 9295eaabf322..8db606fd6d59 100644
--- a/pkgs/applications/misc/lxappearance/default.nix
+++ b/pkgs/applications/misc/lxappearance/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, intltool, pkgconfig, libX11, gtk }:
 
 stdenv.mkDerivation rec {
-  name = "lxappearance-0.5.5";
+  name = "lxappearance-0.6.1";
   src = fetchurl{
     url = "http://downloads.sourceforge.net/project/lxde/LXAppearance/${name}.tar.xz";
-    sha256 = "8cae82e6425ba8a0267774e4d10096df2d91b0597520058331684a5ece068b4c";
+    sha256 = "1phnv1b2jdj2vlibjyc9z01izcf3k5zxj8glsaf0i3vh77zqmqq9";
   };
   buildInputs = [ intltool libX11 pkgconfig gtk ];
   meta = {
