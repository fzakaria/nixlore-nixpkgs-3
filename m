From: "modulistic" <modulistic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pstree: version bump from 2.33 to 2.36
Date: Sun, 05 May 2013 20:02:26 +0000
Message-ID: <504.patch.185d102b665b@nixpkgs.nixlore.dev>
In-Reply-To: <504@nixpkgs.nixlore.dev>
References: <504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504/commits/185d102b665b4f57681038ef08f34c91311523a8
X-GitHub-Login: modulistic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pstree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pstree/default.nix b/pkgs/applications/misc/pstree/default.nix
index 6f5c775cfb33..0d61d3d74cfb 100644
--- a/pkgs/applications/misc/pstree/default.nix
+++ b/pkgs/applications/misc/pstree/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "pstree-2.33";
+  name = "pstree-2.36";
 
   src = fetchurl {
     url = "http://www.sfr-fresh.com/unix/misc/${name}.tar.gz";
-    sha256 = "1469lrhpy6wghlvbjx6lmvh27rakq00x11cpz4n965fg11i121hg";
+    sha256 = "1vx4fndmkkx3bmcv71rpzjjbn24hlfs10pl99dsfhbx16a2d41cx";
   };
 
   unpackPhase = "unpackFile \$src; sourceRoot=.";
