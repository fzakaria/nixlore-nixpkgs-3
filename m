From: "David Rusu" <davidrusu.me@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update net-tools home page
Date: Wed, 18 Nov 2015 05:37:37 +0000
Message-ID: <11111.patch.c46ffb05ff0f@nixpkgs.nixlore.dev>
In-Reply-To: <11111@nixpkgs.nixlore.dev>
References: <11111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11111/commits/c46ffb05ff0f32659aff7fc9c8301a1298c7b77c
X-GitHub-Login: davidrusu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous domain had expired
---
 pkgs/os-specific/linux/net-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/net-tools/default.nix b/pkgs/os-specific/linux/net-tools/default.nix
index 76f4661ecfc1..ac3cad414799 100644
--- a/pkgs/os-specific/linux/net-tools/default.nix
+++ b/pkgs/os-specific/linux/net-tools/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   makeFlags = "BASEDIR=$(out) mandir=/share/man";
 
   meta = {
-    homepage = http://www.tazenda.demon.co.uk/phil/net-tools/;
+    homepage = http://net-tools.sourceforge.net/;
     description = "A set of tools for controlling the network subsystem in Linux";
     license = stdenv.lib.licenses.gpl2Plus;
     platforms = stdenv.lib.platforms.linux;
