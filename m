From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tomcat 5.0: fix src url
Date: Tue, 06 Sep 2016 00:37:34 +0000
Message-ID: <18345.patch.c4a099964214@nixpkgs.nixlore.dev>
In-Reply-To: <18345@nixpkgs.nixlore.dev>
References: <18345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18345/commits/c4a0999642146792906576d55d246abb09a367ef
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/5.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/tomcat/5.0.nix b/pkgs/servers/http/tomcat/5.0.nix
index c15604cb0ae0..0142777a5547 100644
--- a/pkgs/servers/http/tomcat/5.0.nix
+++ b/pkgs/servers/http/tomcat/5.0.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation {
   builder = ./builder.sh;
 
   src = fetchurl {
-    url = http://apache.essentkabel.com/jakarta/tomcat-5/v5.0.27/bin/jakarta-tomcat-5.0.27.tar.gz;
+    url = https://archive.apache.org/dist/tomcat/tomcat-5/archive/v5.0.27/bin/jakarta-tomcat-5.0.27.tar.gz;
     md5 = "b802ee042677e284bcf65738c7bdc3b6";
   };
 
