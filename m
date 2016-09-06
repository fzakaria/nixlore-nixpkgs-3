From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tomcat 5.0: md5->sha256
Date: Tue, 06 Sep 2016 00:37:35 +0000
Message-ID: <18345.patch.e2d94c1e44e5@nixpkgs.nixlore.dev>
In-Reply-To: <18345@nixpkgs.nixlore.dev>
References: <18345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18345/commits/e2d94c1e44e5ca562c1f9376b81a902ab6f6c3c8
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/5.0.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/tomcat/5.0.nix b/pkgs/servers/http/tomcat/5.0.nix
index 0142777a5547..69ea42b8d58c 100644
--- a/pkgs/servers/http/tomcat/5.0.nix
+++ b/pkgs/servers/http/tomcat/5.0.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = https://archive.apache.org/dist/tomcat/tomcat-5/archive/v5.0.27/bin/jakarta-tomcat-5.0.27.tar.gz;
-    md5 = "b802ee042677e284bcf65738c7bdc3b6";
+    sha256 = "0y3xfzb3wch359c6w0a2npxbj3vasrmr5jlvws8m08qn8d5wjgw7";
   };
 
   inherit jdk;
