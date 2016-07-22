From: "wmapp" <wmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Updating checksum.
Date: Fri, 22 Jul 2016 00:46:40 +0000
Message-ID: <17163.patch.8a49a399e670@nixpkgs.nixlore.dev>
In-Reply-To: <17163@nixpkgs.nixlore.dev>
References: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163/commits/8a49a399e6701f6a12b8d7fd022e7a0c74c31852
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/sct/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/sct/default.nix b/pkgs/tools/X11/sct/default.nix
index e4b8238780ce..1890e9c5266b 100644
--- a/pkgs/tools/X11/sct/default.nix
+++ b/pkgs/tools/X11/sct/default.nix
@@ -4,7 +4,7 @@ stdenv.mkDerivation rec {
   buildInputs = [libX11 libXrandr];
   src = fetchurl {
     url = http://www.tedunangst.com/flak/files/sct.c;
-    sha256 = "1321ajd1ph0hyj6pi76ylfcb1csj100lqflrb7n44ni5ybxmy3j2";
+    sha256 = "01f3ndx3s6d2qh2xmbpmhd4962dyh8yp95l87xwrs4plqdz6knhd";
     
     # Discussion regarding the checksum and the source code can be found in issue #17163 
     # The code seems unmaintained, yet an unknown (probably small change) in the code caused 
