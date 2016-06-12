From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Add metadata to wxWidgets.
Date: Sun, 12 Jun 2016 19:59:07 +0000
Message-ID: <16192.patch.a2af5d46e648@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/a2af5d46e64869a5d514d999a7a8a5e67e025be3
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add in missing metadata
---
 pkgs/development/libraries/wxWidgets/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/wxWidgets/default.nix b/pkgs/development/libraries/wxWidgets/default.nix
index 7d608a5d0b7b..c01cd36e3799 100644
--- a/pkgs/development/libraries/wxWidgets/default.nix
+++ b/pkgs/development/libraries/wxWidgets/default.nix
@@ -67,5 +67,8 @@ stdenv.mkDerivation {
   
   meta = {
     platforms = stdenv.lib.platforms.all;
+    homepage = "https://www.wxwidgets.org/";
+    description = "wxWidgets is a C++ library that lets developers create applications for Windows, Mac OS X, Linux and other platforms with a single code base.";
+    longDescription = "wxWidgets gives you a single, easy-to-use API for writing GUI applications on multiple platforms that still utilize the native platform's controls and utilities. Link with the appropriate library for your platform and compiler, and your application will adopt the look and feel appropriate to that platform. On top of great GUI functionality, wxWidgets gives you: online help, network programming, streams, clipboard and drag and drop, multithreading, image loading and saving in a variety of popular formats, database support, HTML viewing and printing, and much more.";
   };
 }
