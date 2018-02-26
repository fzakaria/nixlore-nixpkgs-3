From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drush: 6.1.0 -> 8.1.16
Date: Mon, 26 Feb 2018 04:21:24 +0000
Message-ID: <35614.patch.ab7875f46bd1@nixpkgs.nixlore.dev>
In-Reply-To: <35614@nixpkgs.nixlore.dev>
References: <35614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35614/commits/ab7875f46bd1c19ada89a9d2a76c1adff28026a2
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 8.1.16 with grep in /nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16
- found 8.1.16 in filename of file in /nix/store/flbrvbi6y2jf3csc7a3phl98hpna716m-drush-8.1.16
---
 pkgs/development/tools/misc/drush/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/drush/default.nix b/pkgs/development/tools/misc/drush/default.nix
index f9a640d47038..b2cfed0f6bd1 100644
--- a/pkgs/development/tools/misc/drush/default.nix
+++ b/pkgs/development/tools/misc/drush/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, php, which, makeWrapper, bash, coreutils, ncurses }:
 
 stdenv.mkDerivation rec {
-  name = "drush-6.1.0";
+  name = "drush-8.1.16";
 
   meta = with stdenv.lib; {
     description = "Command-line shell and Unix scripting interface for Drupal";
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   src = fetchurl {
-    url    = https://github.com/drush-ops/drush/archive/6.1.0.tar.gz;
-    sha256 = "1jgnc4jjyapyn04iczvcz92ic0vq8d1w8xi55ismqyy5cxhqj6bp";
+    url    = https://github.com/drush-ops/drush/archive/8.1.16.tar.gz;
+    sha256 = "0k8b57dq7arw102mbmws2q6f9bz4pmnba768n5qbfqw1r92yligi";
   };
 
   consoleTable = fetchurl {
