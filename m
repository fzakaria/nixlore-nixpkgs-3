From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hadoop: 2.2.0 -> 2.8.1
Date: Wed, 18 Oct 2017 14:18:04 +0000
Message-ID: <30537.patch.cabc8d3ec9f1@nixpkgs.nixlore.dev>
In-Reply-To: <30537@nixpkgs.nixlore.dev>
References: <30537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30537/commits/cabc8d3ec9f16fd5685d434914147a0d03188062
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/hadoop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index 9af4cf3f0ed6..8922525ae59b 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
 
-  name = "hadoop-2.2.0";
+  name = "hadoop-2.8.1";
 
   src = fetchurl {
     url = "mirror://apache/hadoop/common/${name}/${name}.tar.gz";
-    sha256 = "0r0kx8arsrvmcfy0693hpv4cz3i0razvk1xa3yhlf3ybb80a8106";
+    sha256 = "1nbppl1jf24jsxxmkgzp0kbwl950f6pb8nj3rmjqab7gg1sm5gmm";
   };
 
   buildInputs = [ makeWrapper ];
