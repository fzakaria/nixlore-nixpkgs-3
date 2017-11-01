From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xandikos: 0.0.11 -> 0.1.0
Date: Wed, 01 Nov 2017 16:22:38 +0000
Message-ID: <31096.patch.ca8b2b191b71@nixpkgs.nixlore.dev>
In-Reply-To: <31096@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096/commits/ca8b2b191b711aca6d59deac88395f3a39eb1b3f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/xandikos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
index cac4120e6fb9..6df521e81604 100644
--- a/pkgs/servers/xandikos/default.nix
+++ b/pkgs/servers/xandikos/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  version = "0.0.11";
+  version = "0.1.0";
   name = "xandikos-${version}";
 
   src = fetchFromGitHub {
     owner = "jelmer";
     repo = "xandikos";
     rev = "v${version}";
-    sha256 = "0qkgcsj702g6aniawv1lya3qddbq9x67c4577klfzw7jk9kybqyc";
+    sha256 = "12r8fciid2qpqf054584ywwh49yddyhhpkpcm6jihzyr5y2r4kn1";
   };
 
   doCheck = false;
