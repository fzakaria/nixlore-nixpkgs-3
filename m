From: "Arvin Moezzi" <moezzia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: upgrade 1.13.0 -> 1.14.0
Date: Tue, 10 Dec 2013 15:12:12 +0000
Message-ID: <1352.patch.cfe1fc4c83c0@nixpkgs.nixlore.dev>
In-Reply-To: <1352@nixpkgs.nixlore.dev>
References: <1352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1352/commits/cfe1fc4c83c01f9213f553ad07c4f3591d081854
X-GitHub-Login: urv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 41f4b4f09042..6c007aadd320 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -4,11 +4,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "calibre-1.13.0";
+  name = "calibre-1.14.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/calibre/${name}.tar.xz";
-    sha256 = "0j0l81jkjzd8n3ciqwxh8zxz945y594xjfsizp3cxjjfhj90aagj";
+    sha256 = "1nwrahh8rkllazwjgwv1a5fxcg0x221760ixm3707ikz33i0qvx6";
   };
 
   inherit python;
