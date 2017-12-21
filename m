From: "Bert Moens" <bert.moens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_espeak:_2016-08-28_=E2=86=92_1.49.2?=
Date: Thu, 21 Dec 2017 07:49:10 +0000
Message-ID: <32924.patch.e0a356d1c79f@nixpkgs.nixlore.dev>
In-Reply-To: <32924@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924/commits/e0a356d1c79fa811ec493e3ac408c00c324d75d7
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index 889506deb768..f4160ff6f808 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -5,13 +5,13 @@
 
 stdenv.mkDerivation rec {
   name = "espeak-ng-${version}";
-  version = "2016-08-28";
+  version = "1.49.2";
 
   src = fetchFromGitHub {
     owner = "espeak-ng";
     repo = "espeak-ng";
-    rev = "b784e77c5708b61feed780d8f1113c4c8eb92200";
-    sha256 = "1whix4mv0qvsvifgpwwbdzhv621as3rxpn9ijqc2683h6k8pvcfk";
+    rev = version;
+    sha256 = "17bbl3zi8214iaaj8kjnancjvmvizwybg3sg17qjq4mf5c6xfg2c";
   };
 
   nativeBuildInputs = [ autoconf automake which libtool pkgconfig ronn ];
