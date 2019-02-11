From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/development/libraries/opencascade-occt/default.nix
Date: Mon, 11 Feb 2019 12:03:32 +0000
Message-ID: <55561.patch.75317678bfba@nixpkgs.nixlore.dev>
In-Reply-To: <55561@nixpkgs.nixlore.dev>
References: <55561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55561/commits/75317678bfbaf7d19c45ee3270419d467dd39140
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: amiloradovsky <miloradovsky@gmail.com>
---
 pkgs/development/libraries/opencascade-occt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencascade-occt/default.nix b/pkgs/development/libraries/opencascade-occt/default.nix
index 75dec9cfc702..52c40d6b8322 100644
--- a/pkgs/development/libraries/opencascade-occt/default.nix
+++ b/pkgs/development/libraries/opencascade-occt/default.nix
@@ -17,7 +17,7 @@ let version = "7.3.0";
 
 in stdenv.mkDerivation {
 
-  name = "opencascade-${version}${patch}";
+  name = "opencascade-occt-${version}";
 
   src = fetchurl {
     name = "occt-${commit}.tar.gz";
