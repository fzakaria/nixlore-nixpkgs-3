From: "Wido den Hollander" <wido@widodh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: Update from 1.2.19 to 1.3.0
Date: Thu, 31 Dec 2015 13:41:59 +0000
Message-ID: <12051.patch.2773dfbb5ea0@nixpkgs.nixlore.dev>
In-Reply-To: <12051@nixpkgs.nixlore.dev>
References: <12051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12051/commits/2773dfbb5ea0810c62df34c0e8ea192ac48d18df
X-GitHub-Login: wido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvirt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 9e69bb8d56f6..54addb397b70 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   name = "libvirt-${version}";
-  version = "1.2.19";
+  version = "1.3.0";
 
   src = fetchurl {
     url = "http://libvirt.org/sources/${name}.tar.gz";
-    sha256 = "0vnxmqf04frrj18lrvq7wc70wh179d382py14006879k0cgi8b18";
+    sha256 = "ebcf5645fa565e3fe2fe94a86e841db9b768cf0e0a7e6cf395c6327f9a23bd64";
   };
 
   buildInputs = [
