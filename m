From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] beets: Update to new upstream version 1.3.9.
Date: Mon, 29 Dec 2014 00:25:49 +0000
Message-ID: <5496.patch.ab5e2b46ab0c@nixpkgs.nixlore.dev>
In-Reply-To: <5496@nixpkgs.nixlore.dev>
References: <5496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5496/commits/ab5e2b46ab0ca050bf69b57acb03e7e93d8a11ac
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/tools/audio/beets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index d12614e0c08d..2e934988ba04 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, buildPythonPackage, pythonPackages, python }:
 
 buildPythonPackage rec {
-  name = "beets-1.3.6";
+  name = "beets-1.3.9";
   namePrefix = "";
 
   src = fetchurl {
     url = "http://pypi.python.org/packages/source/b/beets/${name}.tar.gz";
-    md5 = "59615a54b3ac3983159e77ff9dda373e";
+    md5 = "0211b4abfe7887da22c1413e761fdcb4";
   };
 
   # tests depend on $HOME setting
