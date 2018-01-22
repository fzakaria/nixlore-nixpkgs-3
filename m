From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arc@well.ox.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bwa: 0.7.16a -> 0.7.17
Date: Mon, 22 Jan 2018 02:00:46 +0000
Message-ID: <34125.patch.0d05bcae8c2a@nixpkgs.nixlore.dev>
In-Reply-To: <34125@nixpkgs.nixlore.dev>
References: <34125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34125/commits/0d05bcae8c2aacaaa948dff0ccde201fa753bc86
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/bwa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/bwa/default.nix b/pkgs/applications/science/biology/bwa/default.nix
index bc13032f1aac..d1dbacf053fb 100644
--- a/pkgs/applications/science/biology/bwa/default.nix
+++ b/pkgs/applications/science/biology/bwa/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name    = "bwa-${version}";
-  version = "0.7.16a";
+  version = "0.7.17";
 
   src = fetchurl {
     url = "mirror://sourceforge/bio-bwa/${name}.tar.bz2";
-    sha256 = "0w61zxh6b4isydw5qp6pdb1mc50jg1h8vhahw2xm24w7i1gxpv4g";
+    sha256 = "1zfhv2zg9v1icdlq4p9ssc8k01mca5d1bd87w71py2swfi74s6yy";
   };
 
   buildInputs = [ zlib ];
