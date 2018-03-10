From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] renderdoc: Mark as stable release
Date: Sat, 10 Mar 2018 16:41:30 +0000
Message-ID: <36761.patch.f8e7af087480@nixpkgs.nixlore.dev>
In-Reply-To: <36761@nixpkgs.nixlore.dev>
References: <36761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36761/commits/f8e7af0874801007476dc9c4249b01d7756b68c8
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/renderdoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/renderdoc/default.nix b/pkgs/applications/graphics/renderdoc/default.nix
index c03637199c2e..096005fc10c2 100644
--- a/pkgs/applications/graphics/renderdoc/default.nix
+++ b/pkgs/applications/graphics/renderdoc/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_VERSION_DIST_NAME=NixOS"
     "-DBUILD_VERSION_DIST_VER=${version}"
     "-DBUILD_VERSION_DIST_CONTACT=https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/graphics/renderdoc"
-    "-DBUILD_VERSION_DIST_STABLE=ON"
+    "-DBUILD_VERSION_STABLE=ON"
     "-DRENDERDOC_SWIG_PACKAGE=${custom_swig}"
     # TODO: add once pyside2 is in nixpkgs
     #"-DPYSIDE2_PACKAGE_DIR=${python36Packages.pyside2}"
