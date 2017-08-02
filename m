From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] webkitgtk: remove unreferenced 2.12 and patch
Date: Wed, 02 Aug 2017 09:17:32 +0000
Message-ID: <27870.patch.ec3cb5f65813@nixpkgs.nixlore.dev>
In-Reply-To: <27870@nixpkgs.nixlore.dev>
References: <27870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27870/commits/ec3cb5f65813a8c7897bc80bf0343f8d380efe09
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d6ed4a072fab89fe957af8ca5ebd7210da0e2e4)
---
 .../libraries/webkitgtk/adding-libintl.patch           | 10 ----------
 1 file changed, 10 deletions(-)
 delete mode 100644 pkgs/development/libraries/webkitgtk/adding-libintl.patch

diff --git a/pkgs/development/libraries/webkitgtk/adding-libintl.patch b/pkgs/development/libraries/webkitgtk/adding-libintl.patch
deleted file mode 100644
index b6e8b073c9d4..000000000000
--- a/pkgs/development/libraries/webkitgtk/adding-libintl.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- webkitgtk-2.10.4-orig/Source/WebKit2/CMakeLists.txt	2015-11-11 02:42:51.000000000 -0500
-+++ webkitgtk-2.10.4/Source/WebKit2/CMakeLists.txt	2016-01-31 18:27:49.000000000 -0500
-@@ -738,6 +738,7 @@
- set(WebKit2_LIBRARIES
-     JavaScriptCore
-     WebCore
-+    intl
- )
- 
- set(PluginProcess_LIBRARIES
