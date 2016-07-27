From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleTpmPk11: git-20140925 -> git-20160712
Date: Wed, 27 Jul 2016 20:10:54 +0000
Message-ID: <17317.patch.7cf7bfe341a5@nixpkgs.nixlore.dev>
In-Reply-To: <17317@nixpkgs.nixlore.dev>
References: <17317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17317/commits/7cf7bfe341a5c1c3927f10ca5b2254cd4be8ce33
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/simple-tpm-pk11/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/simple-tpm-pk11/default.nix b/pkgs/tools/security/simple-tpm-pk11/default.nix
index f22966dca4a1..75886399fdc5 100644
--- a/pkgs/tools/security/simple-tpm-pk11/default.nix
+++ b/pkgs/tools/security/simple-tpm-pk11/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchgit, trousers, openssl, opencryptoki, automake, autoconf, libtool }:
 
 stdenv.mkDerivation rec {
-  name = "simple-tpm-pk11-2014-09-25";
+  name = "simple-tpm-pk11-2016-07-12";
 
   src = fetchgit {
     url = "https://github.com/ThomasHabets/simple-tpm-pk11";
-    rev = "f26f10e11344560ff6e1479e6795dc0e5dc49a26";
-    sha256 = "0546lhxssngpkrhg5kmrvn4bm1s2kyd20kvhz3rfavfrvr72cs9k";
+    rev = "6f1f7a6b96ac82965e977cfecb88d930f1d70243";
+    sha256 = "06vf3djp29slh7hrh4hlh3npyl277fy7d77jv9mxa1sk1idjklxc";
   };
 
   buildInputs = [ trousers openssl opencryptoki automake autoconf libtool ];
