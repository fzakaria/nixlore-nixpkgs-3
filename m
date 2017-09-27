From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] guile-lint: use https src url
Date: Wed, 27 Sep 2017 13:53:40 +0000
Message-ID: <29850.patch.e7e52d4b83aa@nixpkgs.nixlore.dev>
In-Reply-To: <29850@nixpkgs.nixlore.dev>
References: <29850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29850/commits/e7e52d4b83aafa62cae374a4f2d7bed7abdc9946
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/guile/guile-lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 91a7f73434e8..68173083c1dc 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -7,8 +7,8 @@ in stdenv.mkDerivation {
   inherit name;
 
   src = fetchurl {
-    url = "http://download.tuxfamily.org/user42/${name}.tar.bz2";
-    sha256 = "5bfcf7a623338b2ef81ac097e3e136eaf32856dd0730b7eeaff3161067b5d0be";
+    url = "https://download.tuxfamily.org/user42/${name}.tar.bz2";
+    sha256 = "1gnhnmki05pkmzpbfc07vmb2iwza6vhy75y03bw2x2rk4fkggz2v";
   };
 
   buildInputs = [ guile ];
