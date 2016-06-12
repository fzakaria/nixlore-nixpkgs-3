From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Add matthewbauer as a maintainer to wxWidgets.
Date: Sun, 12 Jun 2016 19:59:08 +0000
Message-ID: <16192.patch.65fcaea8bc57@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192/commits/65fcaea8bc57612d5bcd82f46016fe6ca6c320b7
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxWidgets/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/wxWidgets/default.nix b/pkgs/development/libraries/wxWidgets/default.nix
index c01cd36e3799..63e1f44d3a4e 100644
--- a/pkgs/development/libraries/wxWidgets/default.nix
+++ b/pkgs/development/libraries/wxWidgets/default.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation {
   
   meta = {
     platforms = stdenv.lib.platforms.all;
+    maintainers = with stdenv.lib.maintainers; [ matthewbauer ];
     homepage = "https://www.wxwidgets.org/";
     description = "wxWidgets is a C++ library that lets developers create applications for Windows, Mac OS X, Linux and other platforms with a single code base.";
     longDescription = "wxWidgets gives you a single, easy-to-use API for writing GUI applications on multiple platforms that still utilize the native platform's controls and utilities. Link with the appropriate library for your platform and compiler, and your application will adopt the look and feel appropriate to that platform. On top of great GUI functionality, wxWidgets gives you: online help, network programming, streams, clipboard and drag and drop, multithreading, image loading and saving in a variety of popular formats, database support, HTML viewing and printing, and much more.";
