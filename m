From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flexibee: 2019.1.0.1 -> 2019.2.0.2
Date: Mon, 25 Feb 2019 10:28:55 +0000
Message-ID: <56336.patch.5b6c56a7ab94@nixpkgs.nixlore.dev>
In-Reply-To: <56336@nixpkgs.nixlore.dev>
References: <56336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56336/commits/5b6c56a7ab94beeebd9ffc42f2d2ed97dcb7e121
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/flexibee/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/flexibee/default.nix b/pkgs/applications/office/flexibee/default.nix
index 96f7c3d468bb..9513e0e2963c 100644
--- a/pkgs/applications/office/flexibee/default.nix
+++ b/pkgs/applications/office/flexibee/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchurl, jre, makeWrapper }:
 
-let basever = "2019.1";
-    version = "${basever}.0.1";in
+let basever = "2019.2";
+    version = "${basever}.0.2";in
 
 stdenv.mkDerivation {
   name = "flexibee-${version}";
 
   src = fetchurl {
     url = "http://download.flexibee.eu/download/${basever}/${version}/flexibee-${version}.tar.gz";
-    sha256 = "9e73b8c670c8e3f9548a7fe7fc7fbb9f4a0205c59564d4de01fd4bf18ef4ed38";
+    sha256 = "13dxv2asmh52dcw704dsz0vgg8kfnzdb5gj0sicdyvjz1df193y1";
   };
 
   nativeBuildInputs = [ makeWrapper ];
