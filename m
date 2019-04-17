From: "Chris Rendle-Short" <chris@killred.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: 1.14.6 -> 1.14.7
Date: Wed, 17 Apr 2019 05:47:38 +0000
Message-ID: <59759.patch.73b26086d17d@nixpkgs.nixlore.dev>
In-Reply-To: <59759@nixpkgs.nixlore.dev>
References: <59759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59759/commits/73b26086d17dc0d0acd8ec3609854012c4217815
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wesnoth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index 137b0e0b6081..bf9e1cdd6354 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wesnoth";
-  version = "1.14.6";
+  version = "1.14.7";
 
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/sourceforge/${pname}/${name}.tar.bz2";
-    sha256 = "0aw3czw3nq8ffakhw2libhvrhnllj61xc5lxpjqv0ig1419s1lj5";
+    sha256 = "0j2yvkcggj5k0r2cqk8ndnj77m37a00srfd9qg7pdpqffbinqpj7";
   };
 
   nativeBuildInputs = [ cmake pkgconfig ];
