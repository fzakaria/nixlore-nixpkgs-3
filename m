From: "239" <239@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivaldi: 2.3.1440.60-1 -> 2.4.1488.36-1
Date: Sat, 06 Apr 2019 13:56:31 +0000
Message-ID: <59067.patch.2ba3215beffb@nixpkgs.nixlore.dev>
In-Reply-To: <59067@nixpkgs.nixlore.dev>
References: <59067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59067/commits/2ba3215beffbbf2ca5c01f922af3193201168811
X-GitHub-Login: 239
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 9537f1365bd1..e055e313487c 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -13,11 +13,11 @@
 stdenv.mkDerivation rec {
   name = "${product}-${version}";
   product = "vivaldi";
-  version = "2.3.1440.60-1";
+  version = "2.4.1488.36-1";
 
   src = fetchurl {
     url = "https://downloads.vivaldi.com/stable/${product}-stable_${version}_amd64.deb";
-    sha256 = "1vw4lyqs87cw7v1jy3dcsgnb56s61zl21q95a3kiavqw7412sips";
+    sha256 = "1m78kk1g3h6jsn3kk37ywx6w4x72690jwx4mgh1pzy37vfxwdqfh";
   };
 
   unpackPhase = ''
