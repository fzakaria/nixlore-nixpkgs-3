From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libvirt: add kmcopper as maintainer
Date: Sun, 19 Apr 2020 13:44:25 +0000
Message-ID: <85562.patch.68f6bcd754d2@nixpkgs.nixlore.dev>
In-Reply-To: <85562@nixpkgs.nixlore.dev>
References: <85562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85562/commits/68f6bcd754d24e29c195ddd92ea167c53048cef3
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix      | 2 +-
 pkgs/development/python-modules/libvirt/5.9.0.nix   | 2 +-
 pkgs/development/python-modules/libvirt/default.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index c1b34879eef3..480a59f3853a 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -132,6 +132,6 @@ in stdenv.mkDerivation rec {
     '';
     license = licenses.lgpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ fpletz globin ];
+    maintainers = with maintainers; [ fpletz globin kmcopper ];
   };
 }
diff --git a/pkgs/development/python-modules/libvirt/5.9.0.nix b/pkgs/development/python-modules/libvirt/5.9.0.nix
index 7b0b7c438d9a..e69c781e1740 100644
--- a/pkgs/development/python-modules/libvirt/5.9.0.nix
+++ b/pkgs/development/python-modules/libvirt/5.9.0.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     homepage = "http://www.libvirt.org/";
     description = "libvirt Python bindings";
     license = licenses.lgpl2;
-    maintainers = [ maintainers.fpletz ];
+    maintainers = with maintainers [ fpletz kmcopper ];
   };
 }
diff --git a/pkgs/development/python-modules/libvirt/default.nix b/pkgs/development/python-modules/libvirt/default.nix
index 43962c7d4d63..e11638a15629 100644
--- a/pkgs/development/python-modules/libvirt/default.nix
+++ b/pkgs/development/python-modules/libvirt/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     homepage = "http://www.libvirt.org/";
     description = "libvirt Python bindings";
     license = licenses.lgpl2;
-    maintainers = [ maintainers.fpletz ];
+    maintainers = with maintainers [ fpletz kmcopper ];
   };
 }
