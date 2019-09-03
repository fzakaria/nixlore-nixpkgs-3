From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] recode: 3.7.2 -> 3.7.4
Date: Tue, 03 Sep 2019 23:48:05 +0000
Message-ID: <68045.patch.68f25ed1a8a3@nixpkgs.nixlore.dev>
In-Reply-To: <68045@nixpkgs.nixlore.dev>
References: <68045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68045/commits/68f25ed1a8a3dd90ef8e1333acbb21f8e5f16134
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rrthomas/recode/blob/v3.7.4/NEWS
(3.7.3 notes as well)
---
 pkgs/tools/text/recode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/recode/default.nix b/pkgs/tools/text/recode/default.nix
index fd98d2642706..cb9e1a84a40e 100644
--- a/pkgs/tools/text/recode/default.nix
+++ b/pkgs/tools/text/recode/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "recode";
-  version = "3.7.2";
+  version = "3.7.4";
 
   # Use official tarball, avoid need to bootstrap/generate build system
   src = fetchurl {
     url = "https://github.com/rrthomas/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
-    sha256 = "1k1rjbcna6xn0nq8na9wi1d54q5671gc4s1ibkgayx95l47rsb4b";
+    sha256 = "0j9rjkgx4r8nah90d2vbi92k33gfmgaqlj72z1ni0vsiccpcgfc8";
   };
 
   nativeBuildInputs = [ python python.pkgs.cython perl intltool flex texinfo libiconv ];
