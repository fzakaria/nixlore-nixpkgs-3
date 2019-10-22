From: "Raphael Borun Das Gupta" <git@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qscintilla: fix qt4-fix patch header
Date: Tue, 22 Oct 2019 08:44:50 +0000
Message-ID: <71646.patch.9967d279941c@nixpkgs.nixlore.dev>
In-Reply-To: <71646@nixpkgs.nixlore.dev>
References: <71646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71646/commits/9967d279941c95ff39d8073e0a6ec8525c75601a
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after backporting from master to release-19.09
---
 pkgs/development/libraries/qscintilla/fix-qt4-build.patch | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qscintilla/fix-qt4-build.patch b/pkgs/development/libraries/qscintilla/fix-qt4-build.patch
index 520a55b1ea21..2d4339f35f43 100644
--- a/pkgs/development/libraries/qscintilla/fix-qt4-build.patch
+++ b/pkgs/development/libraries/qscintilla/fix-qt4-build.patch
@@ -1,7 +1,7 @@
-diff -ur QScintilla_gpl-2.11.2/Qt4Qt5/Qsci/qsciscintillabase.h QScintilla_gpl-2.11.2-fix/Qt4Qt5/Qsci/qsciscintillabase.h
---- Qt4Qt5/Qsci/qsciscintillabase.h	2019-06-25 14:49:27.000000000 +0200
-+++ Qt4Qt5-fix/Qsci/qsciscintillabase.h	2019-10-04 10:22:26.337474261 +0200
-@@ -27,6 +27,7 @@
+diff -ur QScintilla_gpl-2.9.4/Qt4Qt5/Qsci/qsciscintillabase.h QScintilla_gpl-2.9.4-fix/Qt4Qt5/Qsci/qsciscintillabase.h
+--- QScintilla_gpl-2.9.4/Qt4Qt5/Qsci/qsciscintillabase.h	2016-12-25 23:01:54.000000000 +0100
++++ QScintilla_gpl-2.9.4-fix/Qt4Qt5/Qsci/qsciscintillabase.h	2019-10-22 09:07:55.429260135 +0200
+@@ -31,6 +31,7 @@
  #include <QByteArray>
  #include <QPoint>
  #include <QTimer>
