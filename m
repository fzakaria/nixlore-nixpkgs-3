From: "wmapp" <wmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Changing checksum encoding from hex to base32
Date: Fri, 22 Jul 2016 00:46:36 +0000
Message-ID: <17163.patch.35a1c4f3ca75@nixpkgs.nixlore.dev>
In-Reply-To: <17163@nixpkgs.nixlore.dev>
References: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163/commits/35a1c4f3ca753ffec9ea9c72ef51c5f094b7a1d0
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/sct/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/sct/default.nix b/pkgs/tools/X11/sct/default.nix
index 0197138e757c..efbfef459660 100644
--- a/pkgs/tools/X11/sct/default.nix
+++ b/pkgs/tools/X11/sct/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   buildInputs = [libX11 libXrandr];
   src = fetchurl {
     url = http://www.tedunangst.com/flak/files/sct.c;
-    sha256 = "0dda697ec3f4129d793f8896743d82be09934883f5aeda05c4a2193d7ab3c305";
+    sha256 = "1321ajd1ph0hyj6pi76ylfcb1csj100lqflrb7n44ni5ybxmy3j2";
   };
   phases = ["patchPhase" "buildPhase" "installPhase"];
   patchPhase = ''
