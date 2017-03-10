From: "Thomas Jeffery" <thomastjeffery@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated meson to version 0.39.0
Date: Fri, 10 Mar 2017 20:52:06 +0000
Message-ID: <23725.patch.cc1f915255c0@nixpkgs.nixlore.dev>
In-Reply-To: <23725@nixpkgs.nixlore.dev>
References: <23725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23725/commits/cc1f915255c00b8f61771a4c4e3d5b42add84509
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/meson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index 558b8acf70f1..9ee0d4343f3f 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -1,11 +1,11 @@
 { lib, python3Packages, fetchurl }:
 python3Packages.buildPythonPackage rec {
-  version = "0.35.0";
+  version = "0.39.0";
   name = "meson-${version}";
 
   src = fetchurl {
     url = "mirror://pypi/m/meson/${name}.tar.gz";
-    sha256 = "0w4vian55cwcv2m5qzn73aznf9a0y24cszqb7dkpahrb9yrg25l3";
+    sha256 = "eac71036ae0e7c692873880fd32c55ca28e99f56630d118ca9c78fbd986c6c97";
   };
 
   meta = with lib; {
