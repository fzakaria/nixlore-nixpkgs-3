From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgcenter: 0.5.0 -> 0.6.1
Date: Wed, 13 Mar 2019 11:35:12 +0000
Message-ID: <57574.patch.690fe3db3839@nixpkgs.nixlore.dev>
In-Reply-To: <57574@nixpkgs.nixlore.dev>
References: <57574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57574/commits/690fe3db38391125f60d9794ede588638b823a20
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pgcenter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/pgcenter/default.nix b/pkgs/tools/misc/pgcenter/default.nix
index 81a98b562f71..c3c1d4aa48ba 100644
--- a/pkgs/tools/misc/pgcenter/default.nix
+++ b/pkgs/tools/misc/pgcenter/default.nix
@@ -1,8 +1,8 @@
 { stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
-  name = "pgcenter-${version}";
-  version = "0.5.0";
+  pname = "pgcenter";
+  version = "0.6.1";
 
   goPackagePath = "github.com/lesovsky/pgcenter";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner  = "lesovsky";
     repo   = "pgcenter";
     rev    = "v${version}";
-    sha256 = "1bbpzli8hh5356gink6byk085zyfwxi8wigdy5cbadppx4qnk078";
+    sha256 = "12wyi6vc3i0dq76mrvv5r632ks90xppcra5g7rjf54vg4291kycy";
   };
 
   goDeps = ./deps.nix;
