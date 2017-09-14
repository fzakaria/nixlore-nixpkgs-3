From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numix-gtk-theme: 2017-02-15 -> 2017-07-26
Date: Thu, 14 Sep 2017 20:37:26 +0000
Message-ID: <29395.patch.3b00915b9f75@nixpkgs.nixlore.dev>
In-Reply-To: <29395@nixpkgs.nixlore.dev>
References: <29395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29395/commits/3b00915b9f75b0a6fc69e6f77e0aba5864af8b65
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/themes/numix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/themes/numix/default.nix b/pkgs/misc/themes/numix/default.nix
index c2f6fb210586..4e1963536a87 100644
--- a/pkgs/misc/themes/numix/default.nix
+++ b/pkgs/misc/themes/numix/default.nix
@@ -3,14 +3,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2017-02-15";
+  version = "2017-07-26";
   name = "numix-gtk-theme-${version}";
 
   src = fetchFromGitHub {
     repo = "numix-gtk-theme";
     owner = "numixproject";
-    rev = "f25d7e04353543e03fd155f4d9dfa80fc6b551f2";
-    sha256 = "0n57airi1kgg754099sdq40bb0mbp4my385fvslnsjv5d4h8jhvq";
+    rev = "858e6292c4336302be4d499c9b085a891b4c3b40";
+    sha256 = "1z9l13px79yk42874dlh8z6p7chlngwarfnki89win3g2xvclz8q";
   };
 
   nativeBuildInputs = [ sass glib libxml2 gdk_pixbuf ];
