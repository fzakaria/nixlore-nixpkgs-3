From: "fro_ozen" <fro_ozen@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change dina-font's platform to platform.unix
Date: Thu, 04 Jun 2015 21:11:24 +0000
Message-ID: <8180.patch.c5993a1988d7@nixpkgs.nixlore.dev>
In-Reply-To: <8180@nixpkgs.nixlore.dev>
References: <8180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8180/commits/c5993a1988d78bf924701d0b6f42aab2cdbffbd4
X-GitHub-Login: froozen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/dina/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/dina/default.nix b/pkgs/data/fonts/dina/default.nix
index e79dcd014d3b..be420df48865 100644
--- a/pkgs/data/fonts/dina/default.nix
+++ b/pkgs/data/fonts/dina/default.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation rec {
     downloadPage = https://www.donationcoder.com/Software/Jibz/Dina/;
     license = licenses.free;
     maintainers = [ maintainers.prikhi ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
