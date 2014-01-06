From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] distutils.cfg: name as others coding conventions for python packages
Date: Mon, 06 Jan 2014 22:49:23 +0000
Message-ID: <1467.patch.ab6865c3a486@nixpkgs.nixlore.dev>
In-Reply-To: <1467@nixpkgs.nixlore.dev>
References: <1467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1467/commits/ab6865c3a486ebd5ec4e6d95572268aae4303e2f
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distutils-cfg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/distutils-cfg/default.nix b/pkgs/development/python-modules/distutils-cfg/default.nix
index 7b0f36286980..190c663b471a 100644
--- a/pkgs/development/python-modules/distutils-cfg/default.nix
+++ b/pkgs/development/python-modules/distutils-cfg/default.nix
@@ -16,7 +16,7 @@ let
     ${extraCfg}
   '';
 in stdenv.mkDerivation {
-  name = "distutils.cfg-python${python.version}";
+  name = "${python.libPrefix}-distutils.cfg";
 
   buildInputs = [ python ];
 
