From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: 3.1.2 -> 3.1.4
Date: Fri, 12 May 2017 20:08:55 +0000
Message-ID: <25747.patch.fef288055a22@nixpkgs.nixlore.dev>
In-Reply-To: <25747@nixpkgs.nixlore.dev>
References: <25747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25747/commits/fef288055a22e2cf7bc1b4591d9f94639a5c1b2c
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/neo4j/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/neo4j/default.nix b/pkgs/servers/nosql/neo4j/default.nix
index a2158c9b5410..65fc4bafd0e2 100644
--- a/pkgs/servers/nosql/neo4j/default.nix
+++ b/pkgs/servers/nosql/neo4j/default.nix
@@ -4,11 +4,11 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "neo4j-${version}";
-  version = "3.1.2";
+  version = "3.1.4";
 
   src = fetchurl {
     url = "http://dist.neo4j.org/neo4j-community-${version}-unix.tar.gz";
-    sha256 = "0kvbsm9mjwqyl3q2myif28a0f11i4rfq3hik07w9cdnrwyd75s40";
+    sha256 = "0pnq13bn5zyfx3cv54qi47373d73vmprib3vqxyxcjgfd61py4pc";
   };
 
   buildInputs = [ makeWrapper jre8 which gawk ];
