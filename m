From: "Tiago de Paula Peixoto" <tiago@skewed.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] graph-tool: Use correct upstream source
Date: Wed, 20 Apr 2016 11:09:10 +0000
Message-ID: <14848.patch.901a9814327b@nixpkgs.nixlore.dev>
In-Reply-To: <14848@nixpkgs.nixlore.dev>
References: <14848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14848/commits/901a9814327b5595eee69f11df81506d971b6c99
X-GitHub-Login: count0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/2.x.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
index 61dfdf9bceaa..79dce352dcea 100644
--- a/pkgs/development/python-modules/graph-tool/2.x.x.nix
+++ b/pkgs/development/python-modules/graph-tool/2.x.x.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   };
 
   src = fetchurl {
-    url = "https://github.com/count0/graph-tool/archive/release-${version}.tar.gz";
+    url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
     sha256 = "3784d4a15b6b5d0e6dab5e3941d24c1e3fee509f7abf9008f64fef2760bd610d";
   };
 
