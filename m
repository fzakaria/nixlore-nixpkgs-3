From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freenect: 0.5.5 -> 0.5.7
Date: Wed, 14 Mar 2018 22:13:40 +0000
Message-ID: <37033.patch.0175bf648af3@nixpkgs.nixlore.dev>
In-Reply-To: <37033@nixpkgs.nixlore.dev>
References: <37033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37033/commits/0175bf648af397675472cf7be9478b22457cc685
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freenect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/freenect/default.nix b/pkgs/development/libraries/freenect/default.nix
index d6767a4cbd3b..07a40bcecf2c 100644
--- a/pkgs/development/libraries/freenect/default.nix
+++ b/pkgs/development/libraries/freenect/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "freenect-${version}";
-  version = "0.5.5";
+  version = "0.5.7";
 
   src = fetchFromGitHub {
     owner = "OpenKinect";
     repo = "libfreenect";
     rev = "v${version}";
-    sha256 = "0qmbagfkxjgbwd2ajn7i5lkic9gx5y02bsnmqm7cjay99zfw9ifx";
+    sha256 = "0vnc7z2avckh4mccqq6alsd2z7xvsh3kaslc5b0gnfxw0j269gl6";
   };
 
   buildInputs = [ libusb freeglut libGLU_combined libXi libXmu ];
