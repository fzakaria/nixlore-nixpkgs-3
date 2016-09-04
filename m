From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpodder: 3.9.0 -> 3.9.1
Date: Sun, 04 Sep 2016 08:11:58 +0000
Message-ID: <18281.patch.8dc936c49f54@nixpkgs.nixlore.dev>
In-Reply-To: <18281@nixpkgs.nixlore.dev>
References: <18281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18281/commits/8dc936c49f54919d51887c2404dbc2d936d47390
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gpodder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index 8e9476cd3d82..f22aaa84b891 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -6,11 +6,11 @@
 pythonPackages.buildPythonApplication rec {
   name = "gpodder-${version}";
 
-  version = "3.9.0";
+  version = "3.9.1";
 
   src = fetchurl {
     url = "http://gpodder.org/src/${name}.tar.gz";
-    sha256 = "1ik954idi0ldnw0wrv7mm71smyb6x66332jxcaf1dxsl12ccm44l";
+    sha256 = "036p9vnkr3if0k548xhhjmcwdaimy3yd24s3xd8vzlp0wdzkzrhn";
   };
 
   postPatch = with stdenv.lib; ''
