From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinc: 1.0.28 -> 1.0.29
Date: Tue, 11 Oct 2016 09:29:51 +0000
Message-ID: <19444.patch.be980dd12f24@nixpkgs.nixlore.dev>
In-Reply-To: <19444@nixpkgs.nixlore.dev>
References: <19444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19444/commits/be980dd12f2433b07673da1dcfda218344eee5c4
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/tinc/default.nix b/pkgs/tools/networking/tinc/default.nix
index f7085e8f5c52..813290494e2e 100644
--- a/pkgs/tools/networking/tinc/default.nix
+++ b/pkgs/tools/networking/tinc/default.nix
@@ -1,12 +1,12 @@
 {stdenv, fetchurl, lzo, openssl, zlib}:
 
 stdenv.mkDerivation rec {
-  version = "1.0.28";
+  version = "1.0.29";
   name = "tinc-${version}";
 
   src = fetchurl {
     url = "http://www.tinc-vpn.org/packages/tinc-${version}.tar.gz";
-    sha256 = "0i5kx3hza359nclyhb60kxlzqyx0phmg175350hww28g6scjcl0b";
+    sha256 = "0y1alzxgds067m83qdkg12hsy6disa2ad3y2i0h1pgpvdxy02mq3";
   };
 
   buildInputs = [ lzo openssl zlib ];
