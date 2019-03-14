From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-all-the-icons-fonts: 3.1.1 -> 3.2.0
Date: Thu, 14 Mar 2019 15:29:56 +0000
Message-ID: <57644.patch.4d3dd92731cb@nixpkgs.nixlore.dev>
In-Reply-To: <57644@nixpkgs.nixlore.dev>
References: <57644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57644/commits/4d3dd92731cb4243b437d4aafb0f356be5bc2a1d
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix b/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix
index 10305a8c2d2b..d2b376f5bba0 100644
--- a/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix
+++ b/pkgs/data/fonts/emacs-all-the-icons-fonts/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchzip }:
 
 let
-  version = "3.1.1";
+  version = "3.2.0";
 in fetchzip {
   name = "emacs-all-the-icons-fonts-${version}";
 
