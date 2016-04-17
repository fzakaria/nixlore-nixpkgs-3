From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] qt55.qtbase: debug NIX_PROFILES paths
Date: Sun, 17 Apr 2016 00:17:51 +0000
Message-ID: <14770.patch.e6c91d586cd2@nixpkgs.nixlore.dev>
In-Reply-To: <14770@nixpkgs.nixlore.dev>
References: <14770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14770/commits/e6c91d586cd2ea5e5d3c7180fddd8e2992f1c2fa
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.5/qtbase/debug-nix-profiles-paths.patch     | 0
 pkgs/development/libraries/qt-5/5.5/qtbase/series                | 1 +
 2 files changed, 1 insertion(+)
 create mode 100644 pkgs/development/libraries/qt-5/5.5/qtbase/debug-nix-profiles-paths.patch

diff --git a/pkgs/development/libraries/qt-5/5.5/qtbase/debug-nix-profiles-paths.patch b/pkgs/development/libraries/qt-5/5.5/qtbase/debug-nix-profiles-paths.patch
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/libraries/qt-5/5.5/qtbase/series b/pkgs/development/libraries/qt-5/5.5/qtbase/series
index 2196d8383752..fbe309909049 100644
--- a/pkgs/development/libraries/qt-5/5.5/qtbase/series
+++ b/pkgs/development/libraries/qt-5/5.5/qtbase/series
@@ -7,3 +7,4 @@ xdg-config-dirs.patch
 nix-profiles-library-paths.patch
 compose-search-path.patch
 libressl.patch
+debug-nix-profiles-paths.patch
