From: "Jean-Pierre PRUNARET" <jean-pierre+git@prunetwork.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rpm: 4.13.0-rc1 -> 4.13.0.1
Date: Tue, 28 Mar 2017 21:11:15 +0000
Message-ID: <24421.patch.a3feb9a5ba38@nixpkgs.nixlore.dev>
In-Reply-To: <24421@nixpkgs.nixlore.dev>
References: <24421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24421/commits/a3feb9a5ba389a307d9a34c2a45a4889415e068d
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RPM 4.13.0.1 Release Notes
* http://rpm.org/wiki/Releases/4.13.0.1.html
* SHA1SUM: 9566f95f38fcb214e439c552f378c2f64ba0aff9
---
 pkgs/tools/package-management/rpm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 6c3a63119b06..844339f91ce6 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, cpio, zlib, bzip2, file, elfutils, libarchive, nspr, nss, popt, db, xz, python, lua, pkgconfig, autoreconfHook }:
 
 stdenv.mkDerivation rec {
-  name = "rpm-4.13.0-rc1";
+  name = "rpm-4.13.0.1";
 
   src = fetchurl {
-    url = "http://www.rpm.org/releases/testing/rpm-4.13.0-rc1.tar.bz2";
-    sha256 = "097mc0kkrf09c01hrgi71df7maahmvayfgsvspnxigvl3xysv8hp";
+    url = "http://ftp.rpm.org/releases/rpm-4.13.x/rpm-4.13.0.1.tar.bz2";
+    sha256 = "03cvbwbfrhm0fa02j7828k1qp05hf2m0fradwcf2nqhrsjkppz17";
   };
 
   outputs = [ "out" "dev" "man" ];
