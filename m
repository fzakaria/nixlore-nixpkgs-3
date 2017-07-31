From: "Martin Wohlert" <martin@b-root-force.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: 2.1.21 -> 2.1.22 https://lists.gnupg.org/pipermail/gnupg-announce/2017q3/000411.html
Date: Mon, 31 Jul 2017 07:38:20 +0000
Message-ID: <27792.patch.3c2c2eef0b66@nixpkgs.nixlore.dev>
In-Reply-To: <27792@nixpkgs.nixlore.dev>
References: <27792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27792/commits/3c2c2eef0b6604202a8cc33dcd5973df15476dbc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/21.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
index e74b0920f4a2..9590ee746b8b 100644
--- a/pkgs/tools/security/gnupg/21.nix
+++ b/pkgs/tools/security/gnupg/21.nix
@@ -15,11 +15,11 @@ assert guiSupport -> pinentry != null;
 stdenv.mkDerivation rec {
   name = "gnupg-${version}";
 
-  version = "2.1.21";
+  version = "2.1.22";
 
   src = fetchurl {
     url = "mirror://gnupg/gnupg/${name}.tar.bz2";
-    sha256 = "1p97limv29p01y79mgnzpwixa50lv53wgdl3ymk9idkmpaldisks";
+    sha256 = "1msazgy1q1pp7y2xr46z0il4pfzmzgzkp7v0hv5cz4hvkspnywa6";
   };
 
   buildInputs = [
