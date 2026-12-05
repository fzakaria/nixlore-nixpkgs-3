From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/72] rPackages.gesel: add missing sysdep
Date: Sat, 05 Dec 2026 20:29:12 +0000
Message-ID: <598093.patch.c0b0333a9059@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/c0b0333a90596d4be6c5bac4032ee5699030f1a9
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202912.X6U1rmuNtuPKQ34y_QVbHsutRJdQ4nBdOGTLD2ZmTYc@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a883678caaf2..404ad8482334 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1614,6 +1614,7 @@ let
         libxdmcp
       ];
     gert = [ pkgs.libgit2 ];
+    gesel = [ pkgs.zlib ];
     gfilogisreg = [ pkgs.gmp ];
     ggiraph = [ pkgs.libpng ];
     git2r = [ pkgs.libgit2 ];
