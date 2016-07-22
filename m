From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htop: 2.0.1 -> 2.0.2
Date: Fri, 22 Jul 2016 22:05:06 +0000
Message-ID: <17188.patch.0a9eba2aa4cc@nixpkgs.nixlore.dev>
In-Reply-To: <17188@nixpkgs.nixlore.dev>
References: <17188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17188/commits/0a9eba2aa4cc2d5a4afb1ef1566dbe8166155328
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/htop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 26ebf6f822fc..76d659efc52d 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -3,10 +3,10 @@ IOKit }:
 
 stdenv.mkDerivation rec {
   name = "htop-${version}";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchurl {
-    sha256 = "0rjn9ybqx5sav7z4gn18f1q6k23nmqyb6yydfgghzdznz9nn447l";
+    sha256 = "11zlwadm6dpkrlfvf3z3xll26yyffa7qrxd1w72y1kl0rgffk6qp";
     url = "http://hisham.hm/htop/releases/${version}/${name}.tar.gz";
   };
 
