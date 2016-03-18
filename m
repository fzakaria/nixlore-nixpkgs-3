From: "Pierre Dal-Pra" <dalpra.pierre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 1.10.0 -> 1.10.3
Date: Fri, 18 Mar 2016 21:15:59 +0000
Message-ID: <14032.patch.d97805ccd037@nixpkgs.nixlore.dev>
In-Reply-To: <14032@nixpkgs.nixlore.dev>
References: <14032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14032/commits/d97805ccd037525093d3f5c1575c4007e80c6927
X-GitHub-Login: pdalpra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index c8a40277f7a9..65bb6e61117c 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -11,13 +11,13 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "docker-${version}";
-  version = "1.10.0";
+  version = "1.10.3";
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "docker";
     rev = "v${version}";
-    sha256 = "0c3a504gjdh4mxvifi0wcppqhd786d1gxncf04dqlq3l5wisfbbw";
+    sha256 = "0bmrafi0p3fm681y165ps97jki0a8ihl9f0bmpvi22nmc1v0sv6l";
   };
 
   buildInputs = [
