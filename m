From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Fix collision between zed (editor) and ocaml-zed
Date: Mon, 21 Jul 2014 09:55:22 +0000
Message-ID: <3331.patch.fb3f27c0b690@nixpkgs.nixlore.dev>
In-Reply-To: <3331@nixpkgs.nixlore.dev>
References: <3331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3331/commits/fb3f27c0b6909de7958f0f7e8e9dbc072c9e8ecd
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/zed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/zed/default.nix b/pkgs/development/ocaml-modules/zed/default.nix
index d340ddd73699..dc948aedb7d5 100644
--- a/pkgs/development/ocaml-modules/zed/default.nix
+++ b/pkgs/development/ocaml-modules/zed/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   version = "1.3";
-  name = "zed-${version}";
+  name = "ocaml-zed-${version}";
   
   src = fetchurl {
     url = https://github.com/diml/zed/archive/1.3.tar.gz;
