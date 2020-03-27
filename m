From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] minijail: add myself as a maintainer
Date: Fri, 27 Mar 2020 09:24:16 +0000
Message-ID: <83477.patch.70fca41939f3@nixpkgs.nixlore.dev>
In-Reply-To: <83477@nixpkgs.nixlore.dev>
References: <83477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83477/commits/70fca41939f3c6e3f243f4b157bd3d4953d352e2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/minijail/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/minijail/default.nix b/pkgs/tools/system/minijail/default.nix
index 2b4d1deb9f9b..32858051caba 100644
--- a/pkgs/tools/system/minijail/default.nix
+++ b/pkgs/tools/system/minijail/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     homepage = https://android.googlesource.com/platform/external/minijail/;
     description = "Sandboxing library and application using Linux namespaces and capabilities";
     license = stdenv.lib.licenses.bsd3;
-    maintainers = with stdenv.lib.maintainers; [pcarrier];
+    maintainers = with stdenv.lib.maintainers; [ pcarrier qyliss ];
     platforms = stdenv.lib.platforms.linux;
   };
 }
