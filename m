From: "mimadrid" <mimadrid@ucm.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/53] r-modules: fix Rssa package
Date: Fri, 06 Jan 2017 20:02:21 +0000
Message-ID: <21722.patch.fd175e4084d9@nixpkgs.nixlore.dev>
In-Reply-To: <21722@nixpkgs.nixlore.dev>
References: <21722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21722/commits/fd175e4084d961c7466be90d2723da646a6397f4
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 293cdbaa7d2c..4ab142891c43 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -332,7 +332,7 @@ let
     rPython = [ pkgs.python ];
     RSclient = [ pkgs.openssl.dev ];
     Rserve = [ pkgs.openssl ];
-    Rssa = [ pkgs.fftw ];
+    Rssa = [ pkgs.fftw.dev ];
     rtfbs = [ pkgs.zlib pkgs.pcre pkgs.bzip2 pkgs.gzip pkgs.readline ];
     rtiff = [ pkgs.libtiff ];
     runjags = [ pkgs.jags ];
