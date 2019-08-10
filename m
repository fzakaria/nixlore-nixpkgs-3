From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] icedtea_web: update homepage
Date: Sat, 10 Aug 2019 07:31:50 +0000
Message-ID: <66422.patch.de14e5b951c8@nixpkgs.nixlore.dev>
In-Reply-To: <66422@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422/commits/de14e5b951c845f2387b82fa91f7ee11bab74f13
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/icedtea-web/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/icedtea-web/default.nix b/pkgs/development/compilers/icedtea-web/default.nix
index 0876da6a16be..193ae0fa2446 100644
--- a/pkgs/development/compilers/icedtea-web/default.nix
+++ b/pkgs/development/compilers/icedtea-web/default.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
       programming language and an implementation of Java Web Start, originally
       based on the NetX project.
     '';
-    homepage = http://icedtea.classpath.org/wiki/IcedTea-Web;
+    homepage = https://github.com/adoptopenjdk/icedtea-web;
     maintainers = with stdenv.lib.maintainers; [ wizeman ];
     platforms = stdenv.lib.platforms.linux;
   };
