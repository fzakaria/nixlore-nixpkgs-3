From: "Mesh33" <vincent.turrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] units: 2.13 -> 2.14
Date: Wed, 19 Apr 2017 22:16:34 +0000
Message-ID: <25042.patch.1675d54db37d@nixpkgs.nixlore.dev>
In-Reply-To: <25042@nixpkgs.nixlore.dev>
References: <25042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25042/commits/1675d54db37d98e38f583b96d6daa6751ba5a681
X-GitHub-Login: Mesh33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/units/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/units/default.nix b/pkgs/tools/misc/units/default.nix
index e8b93569c729..90758e909e5b 100644
--- a/pkgs/tools/misc/units/default.nix
+++ b/pkgs/tools/misc/units/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "units-${version}";
-  version = "2.13";
+  version = "2.14";
 
   src = fetchurl {
     url = "mirror://gnu/units/${name}.tar.gz";
-    sha256 = "1awhjw9zjlfb8s5g3yyx63f7ddfcr1sanlbxpqifmrgq24ql198b";
+    sha256 = "9d33893d82f3ddd831d5822992007c40bcd0826ae67d3cbc96539951fb0a82e8";
   };
 
   buildInputs = [ readline ];
