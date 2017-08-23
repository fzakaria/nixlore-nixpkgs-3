From: "Philipp Middendorf" <middendorf@plapadoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thrift: increase version to 0.10.0
Date: Wed, 23 Aug 2017 10:06:24 +0000
Message-ID: <28497.patch.d8af35832341@nixpkgs.nixlore.dev>
In-Reply-To: <28497@nixpkgs.nixlore.dev>
References: <28497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28497/commits/d8af35832341d73e3e22a393debb54dbe92a35d0
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/thrift/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
index e48ce2315908..ac89620c8116 100644
--- a/pkgs/development/libraries/thrift/default.nix
+++ b/pkgs/development/libraries/thrift/default.nix
@@ -3,12 +3,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "thrift-${version}";
-  version = "0.9.3";
+  name = "thrift-0.10.0";
+  version = "0.10.0";
 
   src = fetchurl {
     url = "http://archive.apache.org/dist/thrift/${version}/${name}.tar.gz";
-    sha256 = "17lnchan9q3qdg222rgjjai6819j9k755s239phdv6n0183hlx5h";
+    sha256 = "02x1xw0l669idkn6xww39j60kqxzcbmim4mvpb5h9nz8wqnx1292";
   };
 
   #enableParallelBuilding = true; problems on hydra
