From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libtbb: correctly set license to asl20
Date: Sat, 21 Oct 2017 14:33:58 +0000
Message-ID: <30653.patch.f21a7fb6dfb8@nixpkgs.nixlore.dev>
In-Reply-To: <30653@nixpkgs.nixlore.dev>
References: <30653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30653/commits/f21a7fb6dfb8991e1cfaaf652eb2fb6c543bc4e4
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libtbb/default.nix b/pkgs/development/libraries/libtbb/default.nix
index 731aaaf15568..1422f6c5ceb9 100644
--- a/pkgs/development/libraries/libtbb/default.nix
+++ b/pkgs/development/libraries/libtbb/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.threadingbuildingblocks.org/";
     description = "High level abstract threading library";
     platforms = platforms.unix;
-    license = licenses.apache2;
+    license = licenses.asl20;
     maintainers = with maintainers; [ dizfer ];
   };
 }
