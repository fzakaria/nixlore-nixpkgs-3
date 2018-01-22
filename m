From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arc@well.ox.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parallel: 20171022 -> 20180122
Date: Mon, 22 Jan 2018 00:59:40 +0000
Message-ID: <34121.patch.51f1460f80de@nixpkgs.nixlore.dev>
In-Reply-To: <34121@nixpkgs.nixlore.dev>
References: <34121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34121/commits/51f1460f80debe3282ef2b78d62be29afcc8e1b2
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/parallel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
index 676db3ab69c8..e85d26fb0587 100644
--- a/pkgs/tools/misc/parallel/default.nix
+++ b/pkgs/tools/misc/parallel/default.nix
@@ -1,11 +1,11 @@
 { fetchurl, stdenv, perl, makeWrapper, procps }:
 
 stdenv.mkDerivation rec {
-  name = "parallel-20171022";
+  name = "parallel-20180122";
 
   src = fetchurl {
     url = "mirror://gnu/parallel/${name}.tar.bz2";
-    sha256 = "18pq10npl7g764ww7cy9r5n5s3kiy984jclf932qfgndcxsbpqpp";
+    sha256 = "1wkbppb4mc56grl6jsp803sf0hm7mg5ff7qmxalp7sd0vxqw41p9";
   };
 
   nativeBuildInputs = [ makeWrapper perl ];
