From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_darkhttpd:_platforms.linux_=E2=86=92_platforms.all?=
Date: Thu, 13 Jul 2017 19:51:15 +0000
Message-ID: <27361.patch.a9ea9d4f5627@nixpkgs.nixlore.dev>
In-Reply-To: <27361@nixpkgs.nixlore.dev>
References: <27361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27361/commits/a9ea9d4f56272df4a8963595435aecd4af8cab66
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/darkhttpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/darkhttpd/default.nix b/pkgs/servers/http/darkhttpd/default.nix
index ba733c5bde58..a30933e51a3c 100644
--- a/pkgs/servers/http/darkhttpd/default.nix
+++ b/pkgs/servers/http/darkhttpd/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "Small and secure static webserver";
     homepage = http://dmr.ath.cx/net/darkhttpd/;
     license = stdenv.lib.licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = [ maintainers.bobvanderlinden ];
   };
 }
