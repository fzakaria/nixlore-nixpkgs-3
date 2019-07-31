From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabian@deal-engine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 0.4.1 -> 0.5.0
Date: Wed, 31 Jul 2019 16:47:13 +0000
Message-ID: <65674.patch.4ee4263fb9d9@nixpkgs.nixlore.dev>
In-Reply-To: <65674@nixpkgs.nixlore.dev>
References: <65674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65674/commits/4ee4263fb9d934a88dd4ca35737a57f597889fdb
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/mill/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
index ff49bea526a1..f929d3105856 100644
--- a/pkgs/development/tools/build-managers/mill/default.nix
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "mill-${version}";
-  version = "0.4.1";
+  version = "0.5.0";
 
   src = fetchurl {
     url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";
-    sha256 = "17im60ckbd5hbpkl4pb3nr3mg5crln4sphd7d0dgzsrs3p9h194x";
+    sha256 = "ecf83db96a32024f14b031ce458b1b3eed01e713265e16c42eb4a894a1a0d654";
   };
 
   nativeBuildInputs = [ makeWrapper ];
