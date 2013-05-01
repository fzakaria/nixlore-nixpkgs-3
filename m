From: "Lennart Kats" <lclkats@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lftp: use a download location that keeps old versions around
Date: Wed, 01 May 2013 09:01:30 +0000
Message-ID: <493.patch.aa555c56ac01@nixpkgs.nixlore.dev>
In-Reply-To: <493@nixpkgs.nixlore.dev>
References: <493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493/commits/aa555c56ac018d1c110d7fc3e77c57c0bd216d5b
X-GitHub-Login: lennartcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/lftp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/lftp/default.nix b/pkgs/tools/networking/lftp/default.nix
index af299674fa99..2bc575bbd02b 100644
--- a/pkgs/tools/networking/lftp/default.nix
+++ b/pkgs/tools/networking/lftp/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   name = "lftp-4.4.5";
 
   src = fetchurl {
-    url = "ftp://ftp.cs.tu-berlin.de/pub/net/ftp/lftp/${name}.tar.xz";
+    url = "ftp://ftp.tuwien.ac.at/infosys/browsers/ftp/lftp/${name}.tar.xz";
     sha256 = "1p3nxsd2an9pdwc3vgwxy8p5nnjrc7mhilikjaddy62cyvxdbpxq";
   };
 
