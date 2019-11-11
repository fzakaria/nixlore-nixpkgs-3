From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] qt59: Remove package sets
Date: Mon, 11 Nov 2019 23:41:57 +0000
Message-ID: <73261.patch.f70c47a90174@nixpkgs.nixlore.dev>
In-Reply-To: <73261@nixpkgs.nixlore.dev>
References: <73261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73261/commits/f70c47a9017495301afa09e6a72fa8a7df648f1c
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing depends on Qt 5.9 any more
---
 .../libraries/qt-5/5.9/default.nix            |  179 -
 pkgs/development/libraries/qt-5/5.9/fetch.sh  |    1 -
 .../qt-5/5.9/qtbase-fixguicmake.patch         |   30 -
 .../qt-5/5.9/qtbase-openssl_1_1.patch         | 3985 -----------------
 .../libraries/qt-5/5.9/qtbase.patch           | 1119 -----
 .../libraries/qt-5/5.9/qtdeclarative.patch    |   33 -
 .../libraries/qt-5/5.9/qtscript.patch         |   13 -
 .../libraries/qt-5/5.9/qtserialport.patch     |   22 -
 .../libraries/qt-5/5.9/qttools.patch          |   71 -
 .../qt-5/5.9/qtwebengine-clang-fix.patch      |   38 -
 ...qtwebengine-darwin-no-platform-check.patch |   50 -
 .../qt-5/5.9/qtwebengine-no-build-skip.patch  |   12 -
 .../libraries/qt-5/5.9/qtwebkit.patch         |   64 -
 pkgs/development/libraries/qt-5/5.9/srcs.nix  |  333 --
 pkgs/top-level/all-packages.nix               |   16 -
 15 files changed, 5966 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/default.nix
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/fetch.sh
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtbase-fixguicmake.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtbase-openssl_1_1.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtbase.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtdeclarative.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtscript.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtserialport.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qttools.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtwebengine-clang-fix.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtwebengine-darwin-no-platform-check.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtwebengine-no-build-skip.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/qtwebkit.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.9/srcs.nix

[nixlore: this patch is 273197 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/qt-5/5.9/default.nix b/pkgs/development/libraries/qt-5/5.9/default.nix
diff --git a/pkgs/development/libraries/qt-5/5.9/fetch.sh b/pkgs/development/libraries/qt-5/5.9/fetch.sh
diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase-fixguicmake.patch b/pkgs/development/libraries/qt-5/5.9/qtbase-fixguicmake.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase-openssl_1_1.patch b/pkgs/development/libraries/qt-5/5.9/qtbase-openssl_1_1.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase.patch b/pkgs/development/libraries/qt-5/5.9/qtbase.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtdeclarative.patch b/pkgs/development/libraries/qt-5/5.9/qtdeclarative.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtscript.patch b/pkgs/development/libraries/qt-5/5.9/qtscript.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtserialport.patch b/pkgs/development/libraries/qt-5/5.9/qtserialport.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qttools.patch b/pkgs/development/libraries/qt-5/5.9/qttools.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtwebengine-clang-fix.patch b/pkgs/development/libraries/qt-5/5.9/qtwebengine-clang-fix.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtwebengine-darwin-no-platform-check.patch b/pkgs/development/libraries/qt-5/5.9/qtwebengine-darwin-no-platform-check.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtwebengine-no-build-skip.patch b/pkgs/development/libraries/qt-5/5.9/qtwebengine-no-build-skip.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/qtwebkit.patch b/pkgs/development/libraries/qt-5/5.9/qtwebkit.patch
diff --git a/pkgs/development/libraries/qt-5/5.9/srcs.nix b/pkgs/development/libraries/qt-5/5.9/srcs.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f70c47a9017495301afa09e6a72fa8a7df648f1c.patch
