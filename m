From: "wmapp" <geripo@divismail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] default.nix: Updated sha256
Date: Fri, 22 Jul 2016 00:46:35 +0000
Message-ID: <17163.patch.335ef0c1f8e9@nixpkgs.nixlore.dev>
In-Reply-To: <17163@nixpkgs.nixlore.dev>
References: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163/commits/335ef0c1f8e9f116afd407c99c20ff9816258f50
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha256 sum was updated from the following
1bivy0sl5v1jsq4jbq6p9hplz6cvw4nx9rc96p2kxsg506rqllc5
to the newer value
0dda697ec3f4129d793f8896743d82be09934883f5aeda05c4a2193d7ab3c305.
---
 pkgs/tools/X11/sct/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/sct/default.nix b/pkgs/tools/X11/sct/default.nix
index 4bf62e53f55b..0197138e757c 100644
--- a/pkgs/tools/X11/sct/default.nix
+++ b/pkgs/tools/X11/sct/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   buildInputs = [libX11 libXrandr];
   src = fetchurl {
     url = http://www.tedunangst.com/flak/files/sct.c;
-    sha256 = "1bivy0sl5v1jsq4jbq6p9hplz6cvw4nx9rc96p2kxsg506rqllc5";
+    sha256 = "0dda697ec3f4129d793f8896743d82be09934883f5aeda05c4a2193d7ab3c305";
   };
   phases = ["patchPhase" "buildPhase" "installPhase"];
   patchPhase = ''
