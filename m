From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt6Packages.libqofono: init at 0.133
Date: Sat, 19 Dec 2026 02:48:23 +0000
Message-ID: <604494.patch.29b6b56a0f00@nixpkgs.nixlore.dev>
In-Reply-To: <604494@nixpkgs.nixlore.dev>
References: <604494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604494/commits/29b6b56a0f0056f7669adee7700444a52ba2d57f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 0be5b04a4763..61e150d90287 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -75,6 +75,8 @@ makeScopeWithSplicing' {
 
       libqglviewer = callPackage ../development/libraries/libqglviewer { };
 
+      libqofono = callPackage ../development/libraries/libqofono { };
+
       libqtpas = callPackage ../development/compilers/fpc/libqtpas.nix { };
 
       libqtdbusmock = callPackage ../development/libraries/libqtdbusmock {
