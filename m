From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wings: 2.2.4 -> 2.2.5
Date: Tue, 24 Dec 2019 22:40:20 +0000
Message-ID: <76457.patch.ab5f78ebc456@nixpkgs.nixlore.dev>
In-Reply-To: <76457@nixpkgs.nixlore.dev>
References: <76457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76457/commits/ab5f78ebc45628ae353de2cce7d831e909e61a9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/wings/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
index 8d6eca7ef32c..4a4e89c6f94c 100644
--- a/pkgs/applications/graphics/wings/default.nix
+++ b/pkgs/applications/graphics/wings/default.nix
@@ -1,10 +1,10 @@
 { fetchurl, stdenv, erlang, cl, libGL, libGLU, runtimeShell }:
 
 stdenv.mkDerivation rec {
-  name = "wings-2.2.4";
+  name = "wings-2.2.5";
   src = fetchurl {
     url = "mirror://sourceforge/wings/${name}.tar.bz2";
-    sha256 = "1xcmifs4vq2810pqqvsjsm8z3lz24ys4c05xkh82nyppip2s89a3";
+    sha256 = "1y6zpsiygyyfiix06lw2p2wa6r3zh36pqgk4hfwh1g29ix5giv4m";
   };
 
   ERL_LIBS = "${cl}/lib/erlang/lib";
