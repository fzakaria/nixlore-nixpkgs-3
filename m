From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paper-gtk-theme: 2016-05-27 -> 2016.08-16
Date: Wed, 07 Dec 2016 19:39:58 +0000
Message-ID: <20984.patch.1678119dcc9c@nixpkgs.nixlore.dev>
In-Reply-To: <20984@nixpkgs.nixlore.dev>
References: <20984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20984/commits/1678119dcc9ce7623bd8ad0932cdaa9d0486a1b9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/paper/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/themes/paper/default.nix b/pkgs/misc/themes/paper/default.nix
index 5dfb54fa493c..32883127c064 100644
--- a/pkgs/misc/themes/paper/default.nix
+++ b/pkgs/misc/themes/paper/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
 
 stdenv.mkDerivation rec {
-  version = "2016-05-27";
+  version = "2016-08-16";
   name = "paper-gtk-theme-${version}";
 
   src = fetchFromGitHub {
     owner = "snwh";
     repo = "paper-gtk-theme";
-    rev = "06fb8b41743dd99410c08a9beabc323e6631d009";
-    sha256 = "1gffjsgs43rvxs8ryd5c3yfrp3a69d5wvjmiixwwp1qn1fr46dni";
+    rev = "f75724fd76fd2e5681a367cca246a51f845320c3";
+    sha256 = "0dqllzjk9ggnbh8vvy2c81p3wq6cj73r30hk7gqhrn8i91w8p896";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "A modern desktop theme suite featuring a mostly flat with a minimal use of shadows for depth";
     homepage = "http://snwh.org/paper";
     license = licenses.gpl3;
-    maintainers = [ maintainers.simonvandel maintainers.romildo ];
     platforms = platforms.linux;
+    maintainers = [ maintainers.simonvandel maintainers.romildo ];
   };
 }
