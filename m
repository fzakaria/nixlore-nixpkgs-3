From: "tjikini" <ildrenchay@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-all-the-icons-fonts: 2.50 -> 2.6.4
Date: Sat, 01 Jul 2017 08:28:36 +0000
Message-ID: <27008.patch.c4d59d886d3c@nixpkgs.nixlore.dev>
In-Reply-To: <27008@nixpkgs.nixlore.dev>
References: <27008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27008/commits/c4d59d886d3cfa4be8c908e77c1ce0fe23ed1312
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix b/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix
index 0e895339f24c..eea190d0a88c 100644
--- a/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix
+++ b/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "emacs-all-the-icons-fonts-${version}";
-  version = "2.50";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "domtronn";
     repo = "all-the-icons.el";
-    rev = "2.5.0";
-    sha256 = "125qw96rzbkv39skxk5511jrcx9hxm0fqcmny6213wzswgdn37z3";
+    rev = version;
+    sha256 = "0xwj8wyj0ywpy4rcqxz15hkr8jnffn7nrp5fnq56j360v8858q8x";
   };
 
   installPhase = ''
