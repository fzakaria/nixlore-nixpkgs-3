From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jquery: 1.11.3 -> 3.2.1
Date: Tue, 27 Feb 2018 03:47:16 +0000
Message-ID: <35738.patch.e6d7f179076d@nixpkgs.nixlore.dev>
In-Reply-To: <35738@nixpkgs.nixlore.dev>
References: <35738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35738/commits/e6d7f179076d743e87accfac0ce430cc802b8a82
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 3.2.1 with grep in /nix/store/7wglxv9icfydgg7zkpisjml0d8ayn38v-jquery-3.2.1
- found 3.2.1 in filename of file in /nix/store/7wglxv9icfydgg7zkpisjml0d8ayn38v-jquery-3.2.1
---
 pkgs/development/libraries/javascript/jquery/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/javascript/jquery/default.nix b/pkgs/development/libraries/javascript/jquery/default.nix
index 103721cadc38..4f609e3e6935 100644
--- a/pkgs/development/libraries/javascript/jquery/default.nix
+++ b/pkgs/development/libraries/javascript/jquery/default.nix
@@ -3,12 +3,12 @@
 with stdenv.lib;
 
 stdenv.mkDerivation rec {
-  name = "jquery-1.11.3";
+  name = "jquery-3.2.1";
 
   src = if compressed then
     fetchurl {
       url = "http://code.jquery.com/${name}.min.js";
-      sha256 = "1f4glgxxn3jnvry3dpzmazj3207baacnap5w20gr2xlk789idfgc";
+      sha256 = "1pl2imaca804jkq29flhbkfga5qqk39rj6j1n179h5b0rj13h247";
     }
     else
     fetchurl {
