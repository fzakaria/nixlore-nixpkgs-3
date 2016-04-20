From: "Tiago de Paula Peixoto" <tiago@skewed.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] graph-tool: Use correct hash
Date: Wed, 20 Apr 2016 11:09:11 +0000
Message-ID: <14848.patch.4c040097fc09@nixpkgs.nixlore.dev>
In-Reply-To: <14848@nixpkgs.nixlore.dev>
References: <14848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14848/commits/4c040097fc09e29af26c98d18cab07cc2a66498e
X-GitHub-Login: count0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/graph-tool/2.x.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/graph-tool/2.x.x.nix b/pkgs/development/python-modules/graph-tool/2.x.x.nix
index 79dce352dcea..4f39d1097b1c 100644
--- a/pkgs/development/python-modules/graph-tool/2.x.x.nix
+++ b/pkgs/development/python-modules/graph-tool/2.x.x.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
-    sha256 = "3784d4a15b6b5d0e6dab5e3941d24c1e3fee509f7abf9008f64fef2760bd610d";
+    sha256 = "03b1pmh2gvsgyq491gvskx8fwgqy9k942faymdnhwpbbbfhx911p";
   };
 
   configureFlags = [
